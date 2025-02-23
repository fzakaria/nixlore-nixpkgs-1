From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.2-unstable-2024-05-14 -> 2.2-unstable-2025-01-24
Date: Sun, 23 Feb 2025 02:54:12 +0000
Message-ID: <383686.rc1966654723@nixpkgs.nixlore.dev>
In-Reply-To: <383686.patch.37f0f5497463@nixpkgs.nixlore.dev>
References: <383686@nixpkgs.nixlore.dev> <383686.patch.37f0f5497463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383686#discussion_r1966654723
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  pkgs,

It doesn't look like `pkgs` is used anywhere in this diff. Is it necessary?
