From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Wed, 19 Feb 2025 23:42:00 +0000
Message-ID: <381276.rc1962536114@nixpkgs.nixlore.dev>
In-Reply-To: <381276.patch.3b484100dc56@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev> <381276.patch.3b484100dc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#discussion_r1962536114
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Use GitHub Copilot with any editor or IDE via the Language Server Protocol";
> +    homepage = "https://github.com/features/copilot";
> +    license = lib.licenses.cc-by-40;

Are there any sources that points this license? I only could find `"license": "https://docs.github.com/en/site-policy/github-terms/github-terms-for-additional-products-and-features",` in `package.json`.
