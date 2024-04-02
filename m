From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Tue, 02 Apr 2024 17:18:59 +0000
Message-ID: <284551.rc1548278325@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540164533@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540164533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1548278325
X-GitHub-Login: infinisil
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

@roberth I see you're [experimenting with more arguments](https://github.com/NixOS/nixpkgs/pull/284551/commits/45cafb71e37e74e82ab14ca82d46d085315c9ec2), but I'd prefer not adding more features to this PR. It was already big enough and effectively ready
