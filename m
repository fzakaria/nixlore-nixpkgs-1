From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp3: 3.9.0 -> 3.10.3
Date: Mon, 13 Jan 2025 19:32:32 +0000
Message-ID: <369808.rc1913709240@nixpkgs.nixlore.dev>
In-Reply-To: <369808.patch.30ad2116fc0b@nixpkgs.nixlore.dev>
References: <369808@nixpkgs.nixlore.dev> <369808.patch.30ad2116fc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369808#discussion_r1913709240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/freerdp/3.nix b/pkgs/applications/networking/remote/freerdp/3.nix
> @@ -69,13 +69,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "freerdp";
> -  version = "3.9.0";
> +  version = "3.10.2";

https://github.com/FreeRDP/FreeRDP/releases/tag/3.10.3
