From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: Fails to open up any .zip file
Date: Thu, 18 Apr 2024 05:36:03 +0000
Message-ID: <304963.c2063037221@nixpkgs.nixlore.dev>
In-Reply-To: <304963@nixpkgs.nixlore.dev>
References: <304963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304963#issuecomment-2063037221
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I recall a similar issue w/ `glib-networking` happening during package development. I never ran into the issue or anything like it, but I think it's dependent on the window manager/desktop environment in use. I'm running XFCE which uses GTK heavily, do you mind sharing which WM you're on?

I'm also a little unfamiliar with GNOME, but I tracked down a [possible fix](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-no-schemas) in the `nixpkgs` manual. I have a branch in my fork of `nixpkgs` [here](https://github.com/peeley/nixpkgs/tree/am2rlauncher-fix-gsettings-error), if you don't mind trying it out and seeing if the error still occurs.
