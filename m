From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Sat, 12 Oct 2024 14:36:46 +0000
Message-ID: <347984.c2408586865@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2408586865
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
The GUI Successfully connects
    In Tablet Settings
        In Device Settings
            Calibration works
                But can be difficult to utilize if the calibration is already far off as you cannot click the calibrators
                But you can export config file then edit it then import if it is too far off to fix with the app
            The work area setter has functionality (it is hard to test extensively with my setup but it looks good)
            In display setting
                Brightness works
                Contrast works
                All Prebuilt Color profiles work
                User Color Profiles work
                    Color temperature adjustment works
                    RGB adjustments work
                    Reset to Default Works
        In Pen Settings
            Pressure works
                Pressure Adjustment works
                Pressure indicator works
                Pressure test zone does not work (This is very minor, I just tested with Krita)
            Tilt works
            Mouse Mode has functionality (It is hard for me to tell)
            Pen Buttons work
            Pen Eraser works
            Shortcut Rebindings Seems to work (I didn't test extensively but all the tests I did do succeeded)
            Reset to Default works
        In Settings
            Common
                Export config works
                Import config works
    Shortcut Remote
        Battery Indicator works
        Rotation works
        Wheel
            Wheel Setter works
            Wheel works
        Keys work
        Key rebinds work
        Key group switching works
    Current Device
        Diagnostic Tool works
        Feedback Works
        Default Works
        Prompt Toggle Works
        Shortcut Keys Toggle does not work
            That being said you can manually disable all of them or import a config where they are all disabled so whatever
```
These tests were done on an Artist Pro 14 (Gen 2) on Arch Linux

All in all fantastic job, this works nearly perfectly and the bugs I did find are incredibly minor. In fact, I would say it has a fraction of as many bugs as the AUR version had, how much of that is due to it being an updated version compared to the AUR version and how much is packaging I am unsure, but the end all be all is that I am very happy with this. The only thing I think it is missing is that it isn't in the application launcher, but I assume that that will be in the final package.
