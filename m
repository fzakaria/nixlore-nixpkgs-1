From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 16 Oct 2024 07:50:27 +0000
Message-ID: <347222.rc1802543191@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1802501046@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1802501046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1802543191
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix

> package.nix seems to be the standard.
>
> I build the package this way :
>
> ```shell
> cd nixpkgs
> nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./pkgs/by-name/ze/zen-browser/package.nix {}'
> ```
Well by default which is working on x86_64darwin is using the `nix-build -A` way.
