#!/bin/bash
# Video 001 build pipeline for the "Nobody Taught Me" channel.
# Runs inside the Higgsfield media sandbox in short idempotent steps
# (each must finish < ~50s): build_video.sh s1|s2|s3|s4|s5|s6|s7
set -e
BASE=https://d8j0ntlcm91z4.cloudfront.net/user_3HCHOcmmpDShRPGBggIt1V5le3y
cd /home/user; mkdir -p fv/images fv/voices fv/cuts fv/blocks fv/cards fv/output; cd fv

assets() { cat <<'LST'
S01 hf_20260730_014727_06e963b4-47fa-4a43-80b2-0e43dd7d88a6.png
S02 hf_20260730_014731_636b79c5-cb11-49a9-ab6a-b119534a1e01.png
S03 hf_20260730_014736_607115df-5834-4c6f-a1b7-bae4a096f06a.png
S04 hf_20260730_014740_31657d72-9460-49ce-9996-3f5444fc2bed.png
S05 hf_20260730_015202_062c1e80-3624-44eb-bef6-76537bfe6237.png
S06 hf_20260730_015205_5f256269-c19c-4f3f-b567-adfc92ebb5c9.png
S07 hf_20260730_015209_b0accbfb-3b4d-4a75-8aa2-7db9a269a84a.png
S08 hf_20260730_015214_ec8ec749-6078-42d3-82c0-6407be6a7f92.png
S09 hf_20260730_015336_1219d1c5-deb3-42d1-80ad-f599ed6eb6c7.png
S10 hf_20260730_015339_ba2e9b3d-bb45-4685-af41-ca5888a3eac3.png
S11 hf_20260730_015342_3d8f08a7-8233-4520-97dc-01a77b223514.png
S12 hf_20260730_015347_f022fe99-10d0-4c3a-a71d-047bdb3fc23b.png
S13 hf_20260730_015522_4ac6c8e8-4597-412b-b400-09ad654fbeb1.png
S14 hf_20260730_015525_ce0b4340-182c-4055-ae02-838f9a12d105.png
S15 hf_20260730_015530_26abb97c-cec6-4538-bd53-15febd426763.png
S16 hf_20260730_015624_37168cac-b990-4254-9589-6871649b41e2.png
S17 hf_20260730_015722_584ad197-502d-434f-ace2-468b9b5db902.png
char hf_20260730_014436_e07334f2-da63-4dce-98ca-251cb197feab.png
V01 hf_20260730_015229_c49c2886-c4d8-4904-994f-ad8f472b23d0.wav
V02 hf_20260730_015235_b529f45f-30d0-4189-9ecb-e2955aeab664.wav
V03 hf_20260730_015350_511172f4-d0aa-44ff-bdcc-9aa9eaee5573.wav
V04 hf_20260730_015300_591770c0-7bc0-45c0-98f9-8a1e68ebcb42.wav
V05 hf_20260730_015421_96c32201-2f01-45e3-be65-a7e314b3563c.wav
V06 hf_20260730_015425_41a30949-75e3-4fa4-8124-f34062f53ab9.wav
V07 hf_20260730_015453_dfdff7b0-4338-4ff7-a2e4-f2b68122e4e7.wav
V08 hf_20260730_015554_629669f7-506a-4939-ac4c-50febeb7b42d.wav
V09 hf_20260730_015558_aaa6f247-691f-4bab-a683-92a7a33dfe9f.wav
V10 hf_20260730_015628_b21a37bd-6c06-4e57-8c1b-724a50768b54.wav
V11 hf_20260730_015646_37fdfd8d-2af4-460f-a70d-9d8ca34664c8.wav
V12 hf_20260730_015921_82944330-5472-41b1-b919-ac5a3f959d65.wav
LST
}

cutspec() { cat <<'CTS'
01 1 S01 1.02 1.12 .50 .50 .50 .50
01 2 S01 1.48 1.58 .68 .66 .40 .42
01 3 S01 1.30 1.18 .30 .34 .58 .55
02 1 S02 1.25 1.38 .65 .62 .45 .42
02 2 S02 1.55 1.55 .25 .45 .50 .50
02 3 S02 1.12 1.02 .50 .50 .50 .50
03 1 S02 1.45 1.32 .32 .35 .42 .46
03 2 S02 1.06 1.16 .55 .52 .55 .52
03 3 S02 1.52 1.62 .72 .70 .52 .54
04 1 S03 1.20 1.32 .38 .45 .50 .50
04 2 S03 1.52 1.42 .66 .62 .38 .42
04 3 S03 1.03 1.12 .50 .50 .55 .52
05 1 S04 1.02 1.12 .50 .50 .50 .50
05 2 S04 1.50 1.60 .35 .37 .40 .42
05 3 S04 1.28 1.16 .68 .64 .55 .52
06 1 S05 1.28 1.40 .62 .60 .50 .48
06 2 S05 1.55 1.55 .40 .25 .55 .55
06 3 S05 1.10 1.02 .50 .50 .50 .50
07 1 S06 1.40 1.28 .35 .38 .45 .48
07 2 S06 1.05 1.15 .52 .50 .52 .50
07 3 S06 1.50 1.62 .65 .62 .42 .45
08 1 S07 1.22 1.34 .40 .46 .55 .52
08 2 S07 1.55 1.45 .62 .58 .50 .52
08 3 S07 1.02 1.12 .50 .50 .50 .50
09 1 S08 1.03 1.13 .50 .50 .50 .50
09 2 S08 1.50 1.60 .60 .62 .45 .44
09 3 S08 1.30 1.18 .35 .38 .55 .52
10 1 S09 1.30 1.42 .60 .58 .52 .50
10 2 S09 1.55 1.55 .30 .48 .60 .58
10 3 S09 1.12 1.03 .50 .50 .50 .50
11 1 S10 1.42 1.30 .38 .42 .45 .48
11 2 S10 1.06 1.16 .55 .52 .50 .50
11 3 S10 1.52 1.60 .62 .60 .40 .42
12 1 S11 1.20 1.32 .45 .50 .50 .48
12 2 S11 1.52 1.60 .60 .58 .45 .44
12 3 S12 1.10 1.25 .50 .50 .50 .50
13 1 S13 1.05 1.15 .50 .50 .50 .50
13 2 S13 1.45 1.55 .30 .32 .55 .54
13 3 S13 1.30 1.20 .68 .65 .50 .50
14 1 S14 1.25 1.37 .55 .52 .50 .48
14 2 S14 1.55 1.62 .45 .47 .45 .44
14 3 S14 1.08 1.02 .50 .50 .50 .50
15 1 S15 1.03 1.14 .50 .50 .55 .52
15 2 S16 1.28 1.16 .55 .52 .50 .50
15 3 S17 1.02 1.14 .50 .50 .50 .50
CTS
}

rc() { # block cut img z0 z1 x0 x1 y0 y1 -> cuts/b<B>c<C>.mp4
  local B=$1 C=$2 IMG=$3 Z0=$4 Z1=$5 X0=$6 X1=$7 Y0=$8 Y1=$9
  [ -s cuts/b${B}c${C}.mp4 ] && return 0
  ffmpeg -nostdin -y -loglevel error -i images/${IMG}_hd.png -vf "zoompan=z='$Z0+($Z1-$Z0)*on/119':x='($X0+($X1-$X0)*on/119)*(iw-iw/zoom)':y='($Y0+($Y1-$Y0)*on/119)*(ih-ih/zoom)':d=120:s=1280x720:fps=30,format=yuv420p" -frames:v 120 -c:v libx264 -preset ultrafast -crf 19 cuts/b${B}c${C}.mp4
}

mk() { convert -size 1280x720 xc:none \( -background none -font Montserrat-ExtraBold -pointsize "$3" -stroke black -strokewidth 5 -fill white -interline-spacing 12 -gravity center label:"$2" \) -gravity south -geometry +0+64 -composite "cards/$1.png"; }

case "$1" in
s1)
  assets | while read -r n f; do d=images; case "$n" in V*) d=voices;; esac; [ -s "$d/$n.${f##*.}" ] || curl -fsSL --retry 3 "$BASE/$f" -o "$d/$n.${f##*.}" & done
  [ -s music.mp3 ] || curl -fsSL 'https://incompetech.com/music/royalty-free/mp3-royaltyfree/Monkeys%20Spinning%20Monkeys.mp3' -o music.mp3 &
  wait
  for f in images/S*.png; do case "$f" in *_hd.png) continue;; esac; [ -s "${f%.png}_hd.png" ] || ffmpeg -y -loglevel error -i "$f" -vf scale=1920:1080 "${f%.png}_hd.png" & done; wait
  echo S1_OK $(ls images | wc -l) $(ls voices | wc -l) ;;
s2) cutspec | head -24 | while read -r a b c d e f g h i; do rc $a $b $c $d $e $f $g $h $i; done; echo S2_OK $(ls cuts | wc -l) ;;
s3) cutspec | tail -21 | while read -r a b c d e f g h i; do rc $a $b $c $d $e $f $g $h $i; done; echo S3_OK $(ls cuts | wc -l) ;;
s4)
  mk c13 "DONUT SPARE: 50 MPH MAX\nGOOD FOR ABOUT 70 MILES" 58
  mk c14 "CHECK YOUR SPARE'S AIR ONCE A YEAR\n(it's probably flat right now)" 50
  mk c15a "STEP 1: PRACTICE IT ONCE\nIN THE DRIVEWAY" 54
  mk c15b "STEP 2: LET A SHOP\nTORQUE IT PROPERLY" 54
  mk c15c "CONGRATS - YOU'RE\nTHE ONE IN FIVE NOW" 58
  for i in 01 02 03 04 05 06 07 08 09 10 11 12; do
    ffmpeg -y -loglevel error -i voices/V$i.wav -af "silenceremove=start_periods=1:start_threshold=-45dB,areverse,silenceremove=start_periods=1:start_threshold=-45dB,areverse" -ar 48000 -ac 2 t.wav
    D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 t.wav)
    O=$(python3 -c "print(max(0,int((12-$D)/2*1000)))")
    ffmpeg -y -loglevel error -i t.wav -af "adelay=${O}ms:all=1,apad" -t 12 blocks/a$i.wav
  done
  for i in 13 14 15; do ffmpeg -y -loglevel error -f lavfi -i anullsrc=r=48000:cl=stereo -t 12 blocks/a$i.wav; done
  echo S4_OK ;;
s5)
  for N in 01 02 03 04 05 06 07 08 09 10 11 12 13 14; do printf "file 'cuts/b${N}c1.mp4'\nfile 'cuts/b${N}c2.mp4'\nfile 'cuts/b${N}c3.mp4'\n" > l.txt; ffmpeg -y -loglevel error -f concat -safe 0 -i l.txt -c copy blocks/v$N.mp4; done
  for N in 13 14; do ffmpeg -y -loglevel error -i blocks/v$N.mp4 -i cards/c$N.png -filter_complex overlay -c:v libx264 -preset ultrafast -crf 19 blocks/w$N.mp4; mv blocks/w$N.mp4 blocks/v$N.mp4; done
  for c in 1 2 3; do L=a; [ $c = 2 ] && L=b; [ $c = 3 ] && L=c; ffmpeg -y -loglevel error -i cuts/b15c$c.mp4 -i cards/c15$L.png -filter_complex overlay -c:v libx264 -preset ultrafast -crf 19 cuts/o15c$c.mp4; done
  printf "file 'cuts/o15c1.mp4'\nfile 'cuts/o15c2.mp4'\nfile 'cuts/o15c3.mp4'\n" > l.txt; ffmpeg -y -loglevel error -f concat -safe 0 -i l.txt -c copy blocks/v15.mp4
  for N in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15; do ffmpeg -y -loglevel error -i blocks/v$N.mp4 -i blocks/a$N.wav -c:v copy -c:a aac -b:a 192k -shortest blocks/b$N.mp4; done
  for N in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15; do echo "file 'blocks/b$N.mp4'"; done > cl.txt
  ffmpeg -y -loglevel error -f concat -safe 0 -i cl.txt -c copy merged.mp4; echo S5_OK ;;
s6)
  ffmpeg -y -loglevel error -i merged.mp4 -stream_loop -1 -i music.mp3 -filter_complex "[1:a]volume=0.12[m];[0:a][m]amix=inputs=2:duration=first:dropout_transition=0,loudnorm=I=-16:TP=-1.5:LRA=11[a]" -map 0:v -map "[a]" -c:v libx264 -preset veryfast -crf 22 -c:a aac -b:a 192k -movflags +faststart output/final.mp4
  ffprobe -v error -show_entries format=duration,size -of csv output/final.mp4; echo S6_OK ;;
s7)
  convert images/char.png -fuzz 4% -trim +repage t.png; W=$(identify -format %w t.png)
  convert t.png -gravity north -crop ${W}x${W}+0+0 +repage -resize 560x560 head.png
  convert -size 800x800 xc:'#F5872E' head.png -gravity center -geometry +0+40 -composite \( -background none -font Montserrat-ExtraBold -pointsize 170 -fill white -stroke black -strokewidth 6 label:'?' \) -gravity northeast -geometry +70+40 -composite logo.png
  convert t.png -resize x340 body.png
  convert -size 2560x1440 xc:'#F5872E' body.png -gravity center -geometry -560+10 -composite -font Montserrat-ExtraBold -pointsize 118 -fill white -stroke black -strokewidth 7 -gravity center -annotate +170-45 'NOBODY TAUGHT ME' -pointsize 44 -stroke none -fill '#3a2410' -annotate +170+65 'the life skills you were just supposed to know' banner.png
  convert images/S01.png -crop 2400x1350+160+120 +repage -resize 1280x720 tb.png
  convert tb.png \( -background none -font Montserrat-ExtraBold -pointsize 118 -stroke black -strokewidth 10 -fill '#FFD500' label:'CHANGE A TIRE?!' \) -gravity south -geometry +0+34 -composite \( -background none -font Montserrat-ExtraBold -pointsize 42 -stroke black -strokewidth 5 -fill white label:'NOBODY TAUGHT ME' \) -gravity northwest -geometry +28+22 -composite thumbnail.png
  echo S7_OK; identify -format '%f %wx%h\n' thumbnail.png logo.png banner.png ;;
*) echo "usage: $0 s1..s7"; exit 1 ;;
esac
