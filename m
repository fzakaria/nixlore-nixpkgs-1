From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 0.15.0 -> 1.6.1
Date: Wed, 12 Mar 2025 20:18:29 +0000
Message-ID: <389151.c2719030650@nixpkgs.nixlore.dev>
In-Reply-To: <389151@nixpkgs.nixlore.dev>
References: <389151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389151#issuecomment-2719030650
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it on aarch64-linux, it compiles and runs, but the webcam does not work it only shows a black screen. I verified that my webcam work i Firefox by going to https://webcamtests.com/

I get the following errors in the console
```log
(python3:204908): Gtk-WARNING **: 21:15:53.217: Unknown key gtk-modules in /home/dennis/.config/gtk-4.0/settings.ini
(python3:204908): Adwaita-WARNING **: 21:15:53.358: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
(python3:204908): GStreamer-CRITICAL **: 21:15:56.538: _gst_util_uint64_scale_int: assertion 'num >= 0' failed
(python3:204908): GStreamer-CRITICAL **: 21:15:56.539: _gst_util_uint64_scale_int: assertion 'num >= 0' failed
(python3:204908): GStreamer-CRITICAL **: 21:15:56.571: _gst_util_uint64_scale_int: assertion 'num >= 0' failed
```
the `GStreamer-CRITICAL` keeps repeating, which most likely is related to camera not working
