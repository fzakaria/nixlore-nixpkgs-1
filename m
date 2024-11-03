From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In package `libfprint-2-tod1-broadcom`, `update-fw.py` is broken due to `glib` > `gobject-introspection` breaking change
Date: Sun, 03 Nov 2024 16:50:21 +0000
Message-ID: <343134.c2453493664@nixpkgs.nixlore.dev>
In-Reply-To: <343134@nixpkgs.nixlore.dev>
References: <343134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343134#issuecomment-2453493664
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, sorry, I must admit I got sidetracked and didn't look into this yet. I will try to wrap the script later this week and add it to the driver package for now.

@ahydronous (and maybe @Artturin?): Would you be willing to test the wrapped script, once I added it to the driver package? Not sure that I can test it well myself, since my chipset seems not to need the firmware update.
