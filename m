From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: mark packages using librusty_v8 as binaryNativeCode
Date: Sat, 11 May 2024 13:29:20 +0000
Message-ID: <308949.rc1597449175@nixpkgs.nixlore.dev>
In-Reply-To: <308949.rc1589867610@nixpkgs.nixlore.dev>
References: <308949@nixpkgs.nixlore.dev> <308949.rc1589867610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308949#discussion_r1597449175
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
> @@ -158,6 +158,10 @@ rustPlatform.buildRustPackage {
>      description = "Open-source developer platform to turn scripts into workflows and UIs";
>      homepage = "https://windmill.dev";
>      license = lib.licenses.agpl3Only;
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryNativeCode

Updated.
