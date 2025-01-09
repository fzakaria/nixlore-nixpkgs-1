From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve lib.compareLists documentation
Date: Thu, 09 Jan 2025 10:22:26 +0000
Message-ID: <368360.rc1908502901@nixpkgs.nixlore.dev>
In-Reply-To: <368360.rc1901237352@nixpkgs.nixlore.dev>
References: <368360@nixpkgs.nixlore.dev> <368360.rc1901237352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368360#discussion_r1908502901
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1330,35 +1330,47 @@ rec {
>            pairs);
>  
>    /**
> -    Compare two lists element-by-element.
> +    Compare two lists element-by-element with a comparison function `cmp`.
> +
> +    List elements are compared in order, the first non-equal pair of elements determines the result.

This is already described in the `comparison function` argument. I would try to not duplicate this information.
