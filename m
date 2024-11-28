From: "theneosloth" <theneosloth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 28 Nov 2024 08:22:58 +0000
Message-ID: <352558.rc1861714815@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1854336693@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1854336693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1861714815
X-GitHub-Login: theneosloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix

Makes sense to me.  Added the substitution for curl and xclip. For uname and tar,  I think they re always part of the [common path](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/common-path.nix)? Tried running them in a pure shell as well

uname is also only used in tests, which I now realize dont return an exit code, so I'm omitting them from the check phase
