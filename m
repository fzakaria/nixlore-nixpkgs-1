From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Mon, 27 Nov 2023 09:54:27 +0000
Message-ID: <269586.rc1405907583@nixpkgs.nixlore.dev>
In-Reply-To: <269586.rc1405695037@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev> <269586.rc1405695037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#discussion_r1405907583
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -278,6 +278,23 @@ rec {
> [...]
> +    instead of throwing the "attribute is missing" error.
> +
> +    Example:
> +      getExistingAttrs [ "a" "b" "d" ] { a = 1; b = 2; c = 3; }
> +      => { a = 1; b = 2; }
> +
> +    Type:
> +      getAttrs :: [String] -> AttrSet -> AttrSet

Oops! Thanks for pointing out.

Addressed.
