From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Mon, 24 Mar 2025 19:00:45 +0000
Message-ID: <391402.rc2010767017@nixpkgs.nixlore.dev>
In-Reply-To: <391402.rc2010706892@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.rc2010706892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2010767017
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pkg-config,
> +  ninja,
> +  cmake,
> +  clang-tools,
> +}:
> +
> +stdenv.mkDerivation {
> +  # TODO: Should this be called `lix-eval-jobs`?

I think I'm going to keep it named `nix-eval-jobs`, and in the future we may want to include its functionality as part of `lix` or as part of a new CLI (like a potential `lix` binary).
