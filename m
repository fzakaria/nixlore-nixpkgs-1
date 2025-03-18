From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-idle: init at 0-unstable-2024-03-11
Date: Tue, 18 Mar 2025 16:57:43 +0000
Message-ID: <390851.rc2001522690@nixpkgs.nixlore.dev>
In-Reply-To: <390851.patch.b01c98086cf9@nixpkgs.nixlore.dev>
References: <390851@nixpkgs.nixlore.dev> <390851.patch.b01c98086cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390851#discussion_r2001522690
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-idle/package.nix b/pkgs/by-name/wl/wl-idle/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "wl-idle";
> +  version = "0-unstable-2025-03-17";

This should be the date of the last commit.
