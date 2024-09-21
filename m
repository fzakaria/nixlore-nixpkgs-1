From: "Blezz-tech" <Blezz-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kando: init at 1.4.0
Date: Sat, 21 Sep 2024 13:05:47 +0000
Message-ID: <337555.c2365179454@nixpkgs.nixlore.dev>
In-Reply-To: <337555@nixpkgs.nixlore.dev>
References: <337555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337555#issuecomment-2365179454
X-GitHub-Login: Blezz-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Kando in KDE Plasma (Wayland)

I get some errors in the console, but everything seems to be working fine

```
~ ❯ kando
Running on Linux (KDE on wayland).
Loading settings from /home/jenya/.config/kando/config.json
Loading settings from /home/jenya/.config/kando/menus.json
[86749:0921/160330.211353:ERROR:atom_cache.cc(229)] Add _NET_WM_WINDOW_TYPE_TOOLBAR to kAtomsToCache
Kando 1.4.0 is ready.
Successfully loaded Kando's renderer process.
[86783:0921/160332.598393:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[86783:0921/160332.604663:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
You are running the latest version of Kando.
[86783:0921/160338.075179:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
