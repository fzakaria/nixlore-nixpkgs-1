From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovi-tool: init at 2.2.0
Date: Mon, 10 Mar 2025 21:39:28 +0000
Message-ID: <383196.rc1988065507@nixpkgs.nixlore.dev>
In-Reply-To: <383196.rc1987912833@nixpkgs.nixlore.dev>
References: <383196@nixpkgs.nixlore.dev> <383196.rc1987912833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383196#discussion_r1988065507
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovi_tool/package.nix b/pkgs/by-name/do/dovi_tool/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  fontconfig,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Had to rebase onto latest unstable. 🤦 The change to buildRustPackage were newer than my local branch.
