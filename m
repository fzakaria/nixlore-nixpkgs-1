From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Wed, 08 Jan 2025 12:31:44 +0000
Message-ID: <364620.rc1907113688@nixpkgs.nixlore.dev>
In-Reply-To: <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev> <364620.patch.3c911b2aca05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#discussion_r1907113688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1107,6 +1107,48 @@ rec {
> [...]
>  
>    };
> +
> +  /**
> +    Merges two option types together.
> +
> +    :::{.note}
> +    Uses the merge function of the first type, to merge it with the second type.

This seems like an implementation detail
