From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix several typos
Date: Fri, 04 Jul 2025 12:25:32 +0000
Message-ID: <422318.rc2185235603@nixpkgs.nixlore.dev>
In-Reply-To: <422318.rc2184688611@nixpkgs.nixlore.dev>
References: <422318@nixpkgs.nixlore.dev> <422318.rc2184688611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422318#discussion_r2185235603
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

> A better version is probably "original function called with `final`".

That still doesn't explain what `final` is here.

> This change is rather about making this sentence grammatically complete and not about fixing the hard-to-grasp meaning.

I understand that, but **I** can't judge whether the fix is correct, before I understand the sentence's meaning.
