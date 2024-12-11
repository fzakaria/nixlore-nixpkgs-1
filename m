From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 11 Dec 2024 17:34:06 +0000
Message-ID: <360893.c2536651365@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2536651365
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had a `/opt/rocm` thing set up, but apparently I ran an out of date version of that workaround from the old(?) wiki https://nixos.wiki/wiki/Amd_Gpu which used `/opt/rocm/hip`. I did have some issues with that when I played around with cmake (cmake complained about things not existing in `/opt/rocm/lib`) and manually added an `/opt/rocm` symlink to clr (outside of nix, just a plain old `ln -s`), which did not help with cmake, but that's probably why the makefile worked.
