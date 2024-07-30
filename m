From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Tue, 30 Jul 2024 21:55:42 +0000
Message-ID: <325541.rc1697647597@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695215018@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695215018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1697647597
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +    };
> +  };
> +in
> +python.pkgs.buildPythonApplication rec {
> +  pname = "weblate";
> +  version = "5.6.2";
> +
> +  pyproject = true;

I'm pretty sure it's the former. I saw it everywhere and I read it's supposed to become the default, with other formats becoming fallbacks.
