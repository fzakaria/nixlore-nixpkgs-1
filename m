From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyuga: init at 1.0.0
Date: Fri, 14 Mar 2025 01:58:12 +0000
Message-ID: <367448.rc1994553979@nixpkgs.nixlore.dev>
In-Reply-To: <367448.patch.83f3850eec61@nixpkgs.nixlore.dev>
References: <367448@nixpkgs.nixlore.dev> <367448.patch.83f3850eec61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367448#discussion_r1994553979
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyuga/package.nix b/pkgs/by-name/hy/hyuga/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "hyuga";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  build-system = [ python3Packages.poetry-core ];

nit: would traditionally be below post patch I think, but not blocking.
