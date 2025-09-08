From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: Add `imapAttrs` and `imapAttrs'`
Date: Mon, 08 Sep 2025 17:17:33 +0000
Message-ID: <270049.rc2330867296@nixpkgs.nixlore.dev>
In-Reply-To: <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
References: <270049@nixpkgs.nixlore.dev> <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270049#discussion_r2330867296
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1054,6 +1055,85 @@ rec {
> [...]
> +
> +    `f`
> +
> +    : A function taking three arguments and returning a name value pair `{name :: String; value:: Any}`
> +
> +    `set`
> +
> +    : The set to map over

attribute set 

We dont really really use "set" (standalone) in our terminology. And if we did in other places we should change it. 
Also for the other places in the docs of this pr probably.
