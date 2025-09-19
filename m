From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suwayomi-server: 1.1.1 -> 2.1.1867
Date: Fri, 19 Sep 2025 14:38:33 +0000
Message-ID: <400589.rc2363125599@nixpkgs.nixlore.dev>
In-Reply-To: <400589.patch.57c298f8cd4b@nixpkgs.nixlore.dev>
References: <400589@nixpkgs.nixlore.dev> <400589.patch.57c298f8cd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400589#discussion_r2363125599
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -42,9 +41,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    };
>  
>    meta = with lib; {
> -    description = "Free and open source manga reader server that runs extensions built for Tachiyomi";

the `meta` section should include a `sourceProvenance` of `[ sourceTypes.binaryBytecode ]`, see https://nixos.org/manual/nixpkgs/stable/#lib.sourceTypes.binaryBytecode
