From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix cross for armv7l
Date: Fri, 13 Dec 2024 11:11:16 +0000
Message-ID: <363237.r2502049549@nixpkgs.nixlore.dev>
In-Reply-To: <363237@nixpkgs.nixlore.dev>
References: <363237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363237#pullrequestreview-2502049549
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ file /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/bin/gsc
/nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/bin/gsc: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/w1wv9qqbkp88gqcy24mr1p2q6qxpg04p-glibc-armv7l-unknown-linux-gnueabihf-2.40-36/lib/ld-linux-armhf.so.3, for GNU/Linux 3.10.0, not stripped
$ /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/bin/gs --help
GPL Ghostscript 10.04.0 (2024-09-18)
Copyright (C) 2024 Artifex Software, Inc.  All rights reserved.
Usage: gs [switches] [file1.ps file2.ps ...]
Most frequently used switches: (you can use # in place of =)
 -dNOPAUSE           no pause after page   | -q       `quiet', fewer messages
 -g<width>x<height>  page size in pixels   | -r<res>  pixels/inch resolution
 -sDEVICE=<devname>  select device         | -dBATCH  exit after last file
 -sOutputFile=<file> select output file: - for stdout, |command for pipe,
                                         embed %d or %ld for page #
Input formats: PostScript PostScriptLevel1 PostScriptLevel2 PostScriptLevel3 PDF
Default output device: x11alpha
Available devices:
   alc1900 alc2000 alc4000 alc4100 alc8500 alc8600 alc9100 ap3250 appledmp
   appleraster atx23 atx24 atx38 bbox bit bitcmyk bitrgb bitrgbtags bj10e
   bj10v bj10vh bj200 bjc600 bjc800 bjc880j bjccmyk bjccolor bjcgray bjcmono
   bmp16 bmp16m bmp256 bmp32b bmpgray bmpmono bmpsep1 bmpsep8 ccr cdeskjet
   cdj1600 cdj500 cdj550 cdj670 cdj850 cdj880 cdj890 cdj970 cdjcolor cdjmono
   cdnj500 cfax chp2200 cif cljet5 cljet5c cljet5pr coslw2p coslwxl cups
   declj250 deskjet devicen dfaxhigh dfaxlow display dj505j djet500 djet500c
   dl2100 dnj650c docxwrite epl2050 epl2050p epl2120 epl2500 epl2750 epl5800
   epl5900 epl6100 epl6200 eplcolor eplmono eps2write eps9high eps9mid epson
   epsonc escp escpage faxg3 faxg32d faxg4 fmlbp fmpr fpng fs600 gdi hl1240
   hl1250 hl7x0 hpdj1120c hpdj310 hpdj320 hpdj340 hpdj400 hpdj500 hpdj500c
   hpdj510 hpdj520 hpdj540 hpdj550c hpdj560c hpdj600 hpdj660c hpdj670c
   hpdj680c hpdj690c hpdj850c hpdj855c hpdj870c hpdj890c hpdjplus
   hpdjportable ibmpro ijs imagen inferno ink_cov inkcov itk24i itk38 iwhi
   iwlo iwlq jetp3852 jj100 jpeg jpegcmyk jpeggray la50 la70 la75 la75plus
   laserjet lbp310 lbp320 lbp8 lex2050 lex3200 lex5700 lex7000 lips2p lips3
   lips4 lips4v lj250 lj3100sw lj4dith lj4dithp lj5gray lj5mono ljet2p ljet3
   ljet3d ljet4 ljet4d ljet4pjl ljetplus ln03 lp1800 lp1900 lp2000 lp2200
   lp2400 lp2500 lp2563 lp3000c lp7500 lp7700 lp7900 lp8000 lp8000c lp8100
   lp8200c lp8300c lp8300f lp8400f lp8500c lp8600 lp8600f lp8700 lp8800c
   lp8900 lp9000b lp9000c lp9100 lp9200b lp9200c lp9300 lp9400 lp9500c
   lp9600 lp9600s lp9800c lps4500 lps6500 lq850 lxm3200 lxm5700m m8510
   md1xMono md2k md50Eco md50Mono md5k mgr4 mgr8 mgrgray2 mgrgray4 mgrgray8
   mgrmono miff24 mj500c mj6000c mj700v2c mj8000c ml600 necp6 npdl nullpage
   oce9050 oki182 oki4w okiibm oprp opvp paintjet pam pamcmyk32 pamcmyk4 pbm
   pbmraw pcl3 pclm pclm8 pcx16 pcx24b pcx256 pcxcmyk pcxgray pcxmono
   pdfimage24 pdfimage32 pdfimage8 pdfwrite pdfwrite pdfwrite pgm pgmraw
   pgnm pgnmraw photoex picty180 pj pjetxl pjxl pjxl300 pkm pkmraw pksm
   pksmraw plan plan9bm planc plang plank planm plib plibc plibg plibk plibm
   png16 png16m png16malpha png256 png48 pngalpha pnggray pngmono pngmonod
   pnm pnmraw ppm ppmraw pppm pr1000 pr1000_4 pr150 pr201 ps2write psdcmyk
   psdcmyk16 psdcmykog psdcmyktags psdcmyktags16 psdrgb psdrgb16 psdrgbtags
   pwgraster pxlcolor pxlmono r4081 rinkj rpdl samsunggdi sj48 spotcmyk
   st800 stcolor t4693d2 t4693d4 t4693d8 tek4696 tiff12nc tiff24nc tiff32nc
   tiff48nc tiff64nc tiffcrle tiffg3 tiffg32d tiffg4 tiffgray tifflzw
   tiffpack tiffscaled tiffscaled24 tiffscaled32 tiffscaled4 tiffscaled8
   tiffsep tiffsep1 txtwrite uniprint urf urfcmyk urfgray urfrgb x11
   x11alpha x11cmyk x11cmyk2 x11cmyk4 x11cmyk8 x11gray2 x11gray4 x11mono xcf
   xes xpswrite
Search path:
   %rom%Resource/Init/ : %rom%lib/ :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/ghostscript/10.04.0/Resource/Init :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/ghostscript/10.04.0/lib :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/ghostscript/10.04.0/Resource/Font :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/ghostscript/fonts :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/fonts/default/ghostscript :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/fonts/default/Type1 :
   /nix/store/pk7i3pnx9cckgajxg8nls7z5f1rgwq02-ghostscript-with-X-armv7l-unknown-linux-gnueabihf-10.04.0/share/fonts/default/TrueType :
   /usr/lib/DPS/outline/base : /usr/openwin/lib/X11/fonts/Type1 :
   /usr/openwin/lib/X11/fonts/TrueType :
   /nix/store/l8amlnrkj4bcv001vlnw0vp3jilwb832-cups-armv7l-unknown-linux-gnueabihf-2.4.11/share/cups/fonts
Ghostscript is also using fontconfig to search for font files
Initialization files are compiled into the executable.
For more information, see https://ghostscript.readthedocs.io/en/gs10.04.0/Use.html
Please report bugs to bugs.ghostscript.com.
```

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
