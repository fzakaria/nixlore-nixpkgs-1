From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: init at 0.5.0
Date: Fri, 04 Jul 2025 05:43:26 +0000
Message-ID: <391139.rc2184467943@nixpkgs.nixlore.dev>
In-Reply-To: <391139.rc2184144135@nixpkgs.nixlore.dev>
References: <391139@nixpkgs.nixlore.dev> <391139.rc2184144135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391139#discussion_r2184467943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "terminal-toys";
> +  version = "0-unstable-2025-03-18";

Do I also need to change the commit message?  If so, what would it be?  Thanks!
