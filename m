From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 8.1.27 -> 8.1.28, 8.2.17 -> 8.2.18, 8.3.4 -> 8.3.6, fix CVE-2024-2756, CVE-2024-3096, CVE-2024-2757
Date: Fri, 12 Apr 2024 21:09:01 +0000
Message-ID: <303711.rc1563201939@nixpkgs.nixlore.dev>
In-Reply-To: <303711.patch.d12c76c716f4@nixpkgs.nixlore.dev>
References: <303711@nixpkgs.nixlore.dev> <303711.patch.d12c76c716f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303711#discussion_r1563201939
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
> @@ -2,8 +2,8 @@
>  
>  let
>    base = callPackage ./generic.nix ((removeAttrs _args [ "fetchpatch" ]) // {
> -    version = "8.1.27";
> -    hash = "sha256-oV/XPqRPLfMLB9JHhuB9GUiw6j7tC4uEVzXVANwov/E=";
> +    version = "8.1.28";
> +    hash = "sha256-i+RQCW4BU8R9dThOfdWVzIl/HVPOAGBwjOlYm8wxQe4=";
>      extraPatches = [

The patch can now be removed.
