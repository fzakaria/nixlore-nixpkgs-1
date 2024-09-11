From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchres: init at 2.2.1
Date: Wed, 11 Sep 2024 02:40:51 +0000
Message-ID: <340709.c2342500436@nixpkgs.nixlore.dev>
In-Reply-To: <340709@nixpkgs.nixlore.dev>
References: <340709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340709#issuecomment-2342500436
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jackpot 🥳

https://github.com/user-attachments/assets/263f7bac-536d-409a-9db3-506b02c4e3e7

All seems to be working as intended now. Awesome job! Thank you @Bot-wxt1221
```
[nix-shell:~]$ switchres 320 240 60 -i /home/damian/Emulation/test/switchres.ini -s
Switchres/SDL2: (sdl2_display): SDL2 video wasn't initialized
Switchres(v2.2.1) add display[0]
Switchres: display[0] options: monitor[generic_15] generation[on]
Switchres: Monitor range 15625.00-15750.00,49.50-65.00,2.000,4.700,8.000,0.064,0.192,1.024,0,0,192,288,448,576
XRANDR: <1> (xrandr_timing) creation (DVI-I-1-0)
XRANDR: <1> (xrandr_timing) checking X availability (early stub)
XRANDR: <1> (init) loading Xrandr library
XRANDR: <1> (init) loading X11 library
XRANDR: <1> (init) version 1.6
XRANDR: <1> (init) check screen number 0
XRANDR: <1> (init) check output connector 'DP-0' active 0 crtc 0 
XRANDR: <1> (init) check output connector 'DP-1' active 0 crtc 0 
XRANDR: <1> (init) check output connector 'HDMI-0' active 1 crtc 1 
XRANDR: <1> (init) check output connector 'DP-2' active 1 crtc 1 
XRANDR: <1> (init) check output connector 'DP-3' active 0 crtc 0 
XRANDR: <1> (init) check output connector 'DP-4' active 1 crtc 1 
XRANDR: <1> (init) check output connector 'DP-5' active 0 crtc 0 
XRANDR: <1> (init) check output connector 'USB-C-0' active 0 crtc 0 
XRANDR: <1> (init) check output connector 'DisplayPort-1-0' active 0 crtc 0 
XRANDR: <1> (init) check output connector 'DVI-I-1-0' active 1 crtc 1 [SELECTED]
XRANDR: <1> (get_timing) mode 0207 640x480 refresh 59.996176 added
Switchres: [  1]  640x 480 @ 59i* : XRANDR timing "640x480_59i 15.689000KHz 59.996176Hz" 13.038000 640 666 727 831 480 483 489 523 interlace  -hsync -vsync
Switchres: Calculating best video mode for 320x240@60.000000 orientation: normal

Switchres: [ 640]x[ 480]_[59=59.996176Hz]
   rng(0):  640 x 480_59.996176i 15.689000 [integ] scale(2.000, 2.000, 1.000) diff(0.000, 0.000, -0.004)

Switchres: (   0)x(   0)_(0=0.000000Hz)
   rng(0):  320 x 240_60.000000p 15.660000 [integ] scale(1.000, 1.000, 1.000) diff(0.000, 0.000, 0.000)

Switchres: normal (320x240@60.000000)->(320x240@60.000000)
   rng(0):  320 x 240_60.000000p 15.660000 [integ] scale(1.000, 1.000, 1.000) diff(0.000, 0.000, 0.000)
Switchres: Modeline "320x240_60 15.660000KHz 60.000000Hz" 6.514560 320 333 364 416 240 242 245 261   -hsync -vsync
XRANDR: <1> (add_mode) create mode SR-1_320x240@60.00
XRANDR: <1> (add_mode) mode 05c7 320x240 refresh 60.000000 added
Switchres: success adding mode XRANDR timing "320x240_60 15.660000KHz 60.000000Hz" 6.514560 320 333 364 416 240 242 245 261   -hsync -vsync
XRANDR: <1> (set_timing) crtc 0  [01dc] 2560x1440+1440+1440
XRANDR: <1> (set_timing) crtc 1  [01bf] 2560x1440+1440+0
XRANDR: <1> (set_timing) crtc 2  [01bf] 1440x2560+0+320
XRANDR: <1> (set_timing) crtc 4* [0207] 640x480+4000+2400 --> [05c7] 320x240+4000+2400 flags [11]
XRANDR: <1> (set_timing) setting screen size to 4320 x 2880
Press ENTER to exit...

XRANDR: <1> (set_timing) crtc 0  [01dc] 2560x1440+1440+1440
XRANDR: <1> (set_timing) crtc 1  [01bf] 2560x1440+1440+0
XRANDR: <1> (set_timing) crtc 2  [01bf] 1440x2560+0+320
XRANDR: <1> (set_timing) crtc 4* [05c7] 320x240+4000+2400 --> [0207] 640x480+4000+2400 flags [11]
XRANDR: <1> (set_timing) setting screen size to 4640 x 2880
XRANDR: <1> (delete_mode) remove mode SR-1_320x240@60.00
Switchres: success deleting mode XRANDR timing "320x240_60 15.660000KHz 60.000000Hz" 6.514560 320 333 364 416 240 242 245 261   -hsync -vsync
```
