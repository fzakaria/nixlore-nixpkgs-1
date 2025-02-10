From: "Ovyerus" <Ovyerus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qimgv: 1.0.3-alpha -> 1.0.3-unstable-2024-10-11
Date: Mon, 10 Feb 2025 07:33:00 +0000
Message-ID: <366375.rc1948519283@nixpkgs.nixlore.dev>
In-Reply-To: <366375.rc1948512543@nixpkgs.nixlore.dev>
References: <366375@nixpkgs.nixlore.dev> <366375.rc1948512543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366375#discussion_r1948519283
X-GitHub-Login: Ovyerus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
> @@ -2,27 +2,25 @@
> [...]
>    lib,
>    fetchFromGitHub,
> -
>    cmake,
>    pkg-config,
> -
>    exiv2,
>    mpv,

I think this was some auto format from my VSCode setup that removed these, wasn't intentional.
