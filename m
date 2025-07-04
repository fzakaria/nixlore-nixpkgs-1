From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix several typos
Date: Fri, 04 Jul 2025 08:06:52 +0000
Message-ID: <422318.rc2184688611@nixpkgs.nixlore.dev>
In-Reply-To: <422318.patch.d779a7da4aa7@nixpkgs.nixlore.dev>
References: <422318@nixpkgs.nixlore.dev> <422318.patch.d779a7da4aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422318#discussion_r2184688611
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -175,7 +175,8 @@ rec {
>      }
>      ```
>  
> -    where `prev` refers to the result of the original function to `final`, and `final` is the result of the composition of the overlay and the original function.
> +    where `prev` refers to the result of the original function applied to `final`,
> +    and `final` is the result of the composition of the overlay and the original function.

I'm not 100% sure about this change. Even if correct, it's still quite confusing. Which `final` is meant in `function applied to final"`? The argument in the original function or in the overlay function? Or something else?
