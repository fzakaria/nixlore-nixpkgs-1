From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kando: init at 1.4.0
Date: Mon, 09 Sep 2024 20:21:04 +0000
Message-ID: <337555.c2339013186@nixpkgs.nixlore.dev>
In-Reply-To: <337555@nixpkgs.nixlore.dev>
References: <337555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337555#issuecomment-2339013186
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested briefly on GNOME. Had to install `gnomeExtensions.kando-integration` first.
I am first time kando user and I do not know what to expect. However I found out that it kinda keeps selecting "Clipboard" automatically after Ctrl+Space.

There are also some messages in the console output:
```
Running on Linux (GNOME on wayland).
Loading settings from /home/daniel/.config/kando/config.json
Loading settings from /home/daniel/.config/kando/menus.json
[93944:0909/221028.882694:ERROR:atom_cache.cc(229)] Add _NET_WM_WINDOW_TYPE_DOCK to kAtomsToCache
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
did not find extension DRI_IMAGE_DRIVER version 2
failed to bind extensions
did not find extension DRI_Mesa version 2
failed to bind extensions
Kando 1.3.0 is ready.
Successfully loaded Kando's renderer process.
[93982:0909/221045.463697:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[93982:0909/221045.468060:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
You are running the latest version of Kando.
[93982:0909/221054.030865:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
