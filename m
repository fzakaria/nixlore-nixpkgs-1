From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: 9.1 -> 10.0
Date: Thu, 23 May 2024 10:53:07 +0000
Message-ID: <304232.rc1611463339@nixpkgs.nixlore.dev>
In-Reply-To: <304232.patch.0b2fd04c0cc5@nixpkgs.nixlore.dev>
References: <304232@nixpkgs.nixlore.dev> <304232.patch.0b2fd04c0cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304232#discussion_r1611463339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
> @@ -86,24 +86,15 @@ lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
> [...]
>      rev = "${pname}-${version}";
> -    hash = "sha256-oDPr51vI+tlT1IiUPufmZh/UE0TNKWrn4RqpnGoGxNo=";
> +    hash = "sha256-vvh9z2hmjvAA7OXgrUmlcrrTE5MRedZzfmhX5FEDKwE=";
>    };
>  
> -  patches = [
> -    # fixes crash in OSPF TE parsing
> -    (fetchpatch {

Not a pressing issue but it was forgotten to remove fetchpatch from the inputs.
