From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: migrate from nodePackages
Date: Mon, 03 Feb 2025 21:56:28 +0000
Message-ID: <372221.rc1940089980@nixpkgs.nixlore.dev>
In-Reply-To: <372221.patch.f4e91ee85ca9@nixpkgs.nixlore.dev>
References: <372221@nixpkgs.nixlore.dev> <372221.patch.f4e91ee85ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372221#discussion_r1940089980
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -sf $out/lib/node_modules/eas-cli-root/packages/eas-cli/bin/run $out/bin/eas
> +    chmod +x $out/bin/eas
> +  '';
> +
> +  meta = {
> +    description = "EAS command line tool from submodule";
> +    homepage = "https://github.com/expo/eas-cli/tree/main/packages/eas-cli";

Is there any reason for this not to just point to the root of the repo? It's the same README file, and gives a better link.
