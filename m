From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Wed, 23 Apr 2025 15:30:31 +0000
Message-ID: <400202.rc2056320357@nixpkgs.nixlore.dev>
In-Reply-To: <400202.rc2055330899@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.rc2055330899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2056320357
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
> @@ -4,9 +4,11 @@
>    fetchFromGitHub,
>    fetchpatch,
>    unstableGitUpdater,
> +  libGLU,

libGL seems to also work
