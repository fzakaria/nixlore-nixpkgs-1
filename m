From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-yaml: init at 1.26.1
Date: Wed, 14 May 2025 23:02:04 +0000
Message-ID: <406932.rc2089881454@nixpkgs.nixlore.dev>
In-Reply-To: <406932.patch.8b166823b1bd@nixpkgs.nixlore.dev>
References: <406932@nixpkgs.nixlore.dev> <406932.patch.8b166823b1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406932#discussion_r2089881454
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-yaml/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-yaml/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoModule,
> +  pulumi,
> +  pulumi-go,
> +  pulumi-random,
> +  nix-update-script,
> +}:
> +buildGoModule rec {

consider using finalAttrs. Not blocking for me but most reviewers prefer it
