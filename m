From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sat, 04 Oct 2025 10:06:33 +0000
Message-ID: <403580.rc2403889548@nixpkgs.nixlore.dev>
In-Reply-To: <403580.rc2297966224@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.rc2297966224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2403889548
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-tab-completion/package.nix b/pkgs/by-name/fz/fzf-tab-completion/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +if !withReadlineSupport then
> +  stdenvNoCC.mkDerivation drvArgs
> +else
> +  rustPlatform.buildRustPackage (
> +    drvArgs
> +    // {
> +      sourceRoot = "source/readline/";
> +      cargoHash = "sha256-Y9zQej5tW3DkptwnqdxxJTFgh1RL/r8xZultCoz0nYg=";

This can be marked as resolved.
