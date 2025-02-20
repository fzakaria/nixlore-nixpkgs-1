From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Thu, 20 Feb 2025 00:02:37 +0000
Message-ID: <381276.rc1962551459@nixpkgs.nixlore.dev>
In-Reply-To: <381276.rc1962536114@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev> <381276.rc1962536114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#discussion_r1962551459
X-GitHub-Login: arunoruto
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

Seems like I jumped too fast to conclusion based on the licencing for the [advisory database](https://docs.github.com/en/site-policy/github-terms/github-terms-for-additional-products-and-features#advisory-database). But I wasn't able to find something better. Maybe make a custom one in this case?
