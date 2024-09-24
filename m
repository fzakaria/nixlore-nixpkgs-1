From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In package `libfprint-2-tod1-broadcom`, `update-fw.py` is broken due to `glib` > `gobject-introspection` breaking change
Date: Tue, 24 Sep 2024 17:29:58 +0000
Message-ID: <343134.c2371897574@nixpkgs.nixlore.dev>
In-Reply-To: <343134@nixpkgs.nixlore.dev>
References: <343134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343134#issuecomment-2371897574
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a look at this later this week, @ahydronous. I'm not quite sure what exactly the `update-fw.py` script does (which firmware versions are updated to which, etc.) and for which systems it is needed (or whether it figures this out automatically?).

The update `update-fw.py` script is actually currently not part of nixpkgs' `libfprint-2-tod1-broadcom` driver package (also not of the [Arch Linux package](https://aur.archlinux.org/packages/libfprint-2-tod1-broadcom), which I used in parts for reference). But if some systems require a firmware update for the driver to work properly, it should probably be provided (maybe as an extra package?).

I'll update this thread when I had time to take a closer look.
