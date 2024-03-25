From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: add mapCartesianProduct function
Date: Mon, 25 Mar 2024 21:23:07 +0000
Message-ID: <298680.rc1538256455@nixpkgs.nixlore.dev>
In-Reply-To: <298680.patch.fe2bead78b10@nixpkgs.nixlore.dev>
References: <298680@nixpkgs.nixlore.dev> <298680.patch.fe2bead78b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298680#discussion_r1538256455
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -913,6 +913,24 @@ rec {
>      ) [{}] (attrNames attrsOfLists);
>  
>  
> +  /**
> +    Return the result of function f applied to the cartesian product of attribute set value combinations.
> +    Equivalent to using cartesianProduct followed by map.
> +

Needs an `Inputs` and `Type` section, see the other functions in this file (though this is [very recent](https://github.com/NixOS/nixpkgs/pull/296186))
