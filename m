From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:33:32 +0000
Message-ID: <406825.rc2090384261@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090384261
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -62,6 +62,17 @@
> [...]
>    attrNamesOnly ? false,
> +
> +  # This flag, if set to true, will inhibit the use of
> +  # `release-lib.packagePlatforms`, instead always
> +  # returning `supportedSystems`. This is so that
> +  # we can properly test that unsupported platforms
> +  # eval properly up to the point of being marked
> +  # as unsupported.

(can't comment suggestions while in commit-by-commit mode, annoying)

I think the second "properly" can go away. "properly test ... eval up to".
