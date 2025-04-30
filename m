From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some-sass-language-server: init at 2.1.2
Date: Wed, 30 Apr 2025 03:42:46 +0000
Message-ID: <400904.rc2067804783@nixpkgs.nixlore.dev>
In-Reply-To: <400904.rc2067803359@nixpkgs.nixlore.dev>
References: <400904@nixpkgs.nixlore.dev> <400904.rc2067803359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400904#discussion_r2067804783
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    tag = "some-sass-language-server@2.1.2";
> +    hash = "sha256-SC/9gnuE3d3WP+XZrGTtQcSOMv1w+myP9iCX3fKnM00=";
> +  };
> +
> +  npmDeps = importNpmLock {
> +    npmRoot = src;
> +    package = lib.importJSON ./package.json;
> +    packageLock = lib.importJSON ./package-lock.json;

Your reply inspired me to take a look again at https://www.npmjs.com/package/some-sass-language-server?activeTab=code  It already has the compiled js file. May be this pull request should be rewritten.
