From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kernel: Module inclusion improvements
Date: Mon, 24 Mar 2025 00:10:41 +0000
Message-ID: <375975.rc2009308149@nixpkgs.nixlore.dev>
In-Reply-To: <375975.rc2009206381@nixpkgs.nixlore.dev>
References: <375975@nixpkgs.nixlore.dev> <375975.rc2009206381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375975#discussion_r2009308149
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1162,6 +1162,13 @@ rec {
>          nestedTypes.finalType = finalType;
>        };
>  
> +    # A list of attrnames is coerced into an attrset of bools by
> +    # setting the values to true.

I don't see any other types in this file linking to the manual like that?
