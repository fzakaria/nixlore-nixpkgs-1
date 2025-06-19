From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 11:25:21 +0000
Message-ID: <417959.rc2156768991@nixpkgs.nixlore.dev>
In-Reply-To: <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2156768991
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/foxglove/foxglove-cli/releases/tag/v${finalAttrs.version}";
> +    description = "Foxglove CLI to interact with the Foxglove platform";
> +    downloadPage = "https://github.com/foxglove/foxglove-cli";
> +    homepage = "https://docs.foxglove.dev/docs/cli";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sascha8a ];
> +    platforms = lib.platforms.x86_64 ++ lib.platforms.aarch64;

Other platforms are broken? This can otherwise be just left out for go packages.
