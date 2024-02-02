From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsedmarc: fix and switch to OpenSearch
Date: Fri, 02 Feb 2024 22:11:29 +0000
Message-ID: <285840.rc1476794228@nixpkgs.nixlore.dev>
In-Reply-To: <285840.patch.0affcca605cc@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev> <285840.patch.0affcca605cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840#discussion_r1476794228
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -37,7 +37,7 @@ in
>            type = lib.types.str;
>            default = "127.0.0.1";
>            description = lib.mdDoc ''
> -            Which port this service should listen on.
> +            Which address this service should listen on.

Can we put this in a separate commit?
