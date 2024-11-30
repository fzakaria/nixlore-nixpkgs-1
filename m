From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvbi: 0.2.42-unstable-2024-03-21 -> 0.2.42-unstable-2024-11-29
Date: Sat, 30 Nov 2024 00:01:16 +0000
Message-ID: <360234.rc1864000444@nixpkgs.nixlore.dev>
In-Reply-To: <360234.rc1863991241@nixpkgs.nixlore.dev>
References: <360234@nixpkgs.nixlore.dev> <360234.rc1863991241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360234#discussion_r1864000444
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-1VTTNfXZ12hJWiW+M1WsE8H/PejrJsT/E2RHZ3OSIC8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Changed to an update, so no patch. :)
