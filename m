From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 28 Aug 2024 11:43:58 +0000
Message-ID: <336221.rc1734529861@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724337281@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724337281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1734529861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -10,11 +10,10 @@
> [...]
> -  nexusmods-app,
>    runCommand,
>    pname ? "nexusmods-app",
>  }:
> -buildDotnetModule rec {
> +buildDotnetModule (finalAttrs: rec {
>    inherit pname;
>    version = "0.4.1";

This is fine like it is.
