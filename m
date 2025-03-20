From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Thu, 20 Mar 2025 11:33:15 +0000
Message-ID: <389086.rc2005407516@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995305795@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995305795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2005407516
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    hash = "sha256-EgHiphpMAL+1ZC+I8PxRHMk1gcyAgHcUm4eoVu67+Qc=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    mkdocs
> +    wcmatch
> +    natsort
> +    pydantic

I did now, but believe that stuff like this should either be done by a linter or marked as optional in reviews. I do not think it's a valuable use of human labor, neither on your nor on my side to go back and forth on this in PRs. There's also hundreds if not thousands of packages in nixpkgs were it's unsorted.
