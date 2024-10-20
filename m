From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoppscotch-community-edition: init at 2024.3.3, add nixos module
Date: Sun, 20 Oct 2024 18:32:49 +0000
Message-ID: <317162.rc1807919035@nixpkgs.nixlore.dev>
In-Reply-To: <317162.patch.804e513a5567@nixpkgs.nixlore.dev>
References: <317162@nixpkgs.nixlore.dev> <317162.patch.804e513a5567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317162#discussion_r1807919035
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoppscotch-community-edition/package.nix b/pkgs/by-name/ho/hoppscotch-community-edition/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      prePnpmInstall
> +      ;
> +    hash = "sha256-9J15k1ZSU4UBuXNN/b+vwRKNsk2MgrTXMRLyYX9TtIg=";

Please rebase and regenerate hashes.

See https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2421873637
