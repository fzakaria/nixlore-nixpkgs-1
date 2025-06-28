From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Sat, 28 Jun 2025 04:11:38 +0000
Message-ID: <418369.rc2173114030@nixpkgs.nixlore.dev>
In-Reply-To: <418369.rc2173085185@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.rc2173085185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2173114030
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pyproject = true;
> +  build-system = [ python3Packages.hatchling ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  dependencies = with python3Packages; [
> +    setuptools

If I get rid of it, my build fails, can you build successfully?
