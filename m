From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Sat, 02 Dec 2023 17:56:40 +0000
Message-ID: <267525.rc1412846725@nixpkgs.nixlore.dev>
In-Reply-To: <267525.rc1406885213@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev> <267525.rc1406885213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#discussion_r1412846725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer-cli/package.nix b/pkgs/by-name/de/devcontainer-cli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  nativeBuildInputs  = [
> +    makeWrapper
> +    nodejs
> +    prefetch-yarn-deps
> +    yarn
> +  ];
> +
> +  runtimeDependencies = [

I think stdenv.mkDerivation is not using this by default.
