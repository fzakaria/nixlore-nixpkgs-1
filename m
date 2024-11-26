From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Tue, 26 Nov 2024 08:59:30 +0000
Message-ID: <359102.rc1858077216@nixpkgs.nixlore.dev>
In-Reply-To: <359102.patch.0817d73bb762@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev> <359102.patch.0817d73bb762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#discussion_r1858077216
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-docs/package.nix b/pkgs/by-name/cr/craft-docs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p $out/Applications/Craft.app
> +    cp -R . $out/Applications/Craft.app
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Craft the best docs in the world";

Is there a more descriptive version of this? It is not clear what the package does from this description
