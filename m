From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Fri, 30 Aug 2024 10:44:33 +0000
Message-ID: <333225.rc1738404313@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1736719859@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1736719859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1738404313
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-smtpd/default.nix b/pkgs/development/python-modules/pytest-smtpd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Vu2D2hfxBYxgXQ4Gjr+jFpac9fjpLL2FftBhnqrcQaA=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    pytest

Mmh interesting. How do I determine that in general? Frequently used packages in `buildInputs`, everything else in `dependencies`?
