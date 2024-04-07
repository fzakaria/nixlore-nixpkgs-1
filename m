From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gparted: doesn't work on plasma 6 wayland session
Date: Sun, 07 Apr 2024 02:46:17 +0000
Message-ID: <299729.c2041285076@nixpkgs.nixlore.dev>
In-Reply-To: <299729@nixpkgs.nixlore.dev>
References: <299729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299729#issuecomment-2041285076
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found [this](https://bbs.archlinux.org/viewtopic.php?id=283330) Arch BBS thread that might be related. In it, it says to put `GDK_BACKEND=x11` in your environment. Does that work?
