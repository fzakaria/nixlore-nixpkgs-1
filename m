From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] cups: add patch for CVE-2024-35235
Date: Tue, 30 Jul 2024 19:38:45 +0000
Message-ID: <330650.rc1697481753@nixpkgs.nixlore.dev>
In-Reply-To: <330650.patch.bdf63d7dcb4c@nixpkgs.nixlore.dev>
References: <330650@nixpkgs.nixlore.dev> <330650.patch.bdf63d7dcb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330650#discussion_r1697481753
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv
>  , fetchurl
> +, fetchpatch

Doh
