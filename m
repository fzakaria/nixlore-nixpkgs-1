From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: init at 0-unstable-2025-07-14
Date: Mon, 14 Jul 2025 10:24:17 +0000
Message-ID: <424373.rc2204498586@nixpkgs.nixlore.dev>
In-Reply-To: <424373.rc2204411176@nixpkgs.nixlore.dev>
References: <424373@nixpkgs.nixlore.dev> <424373.rc2204411176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424373#discussion_r2204498586
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Models.dev is a comprehensive open-source database of AI model specifications, pricing, and capabilities.";

I initially left the article "A" in place, but after reviewing the linked manual section, I have now removed it.
