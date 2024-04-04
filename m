From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Thu, 04 Apr 2024 10:04:22 +0000
Message-ID: <284551.rc1551379550@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540164533@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540164533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1551379550
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -614,6 +620,102 @@ rec {
>        nestedTypes.elemType = elemType;
>      };
>  
> +    attrTag = tags: attrTagWith { inherit tags; };
> +
> +    attrTagWith = args@{ tags }:

I've removed `attrTagWith`.
