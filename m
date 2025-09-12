From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.doubles: init at 1.5.3
Date: Fri, 12 Sep 2025 14:43:11 +0000
Message-ID: <357592.rc2344473714@nixpkgs.nixlore.dev>
In-Reply-To: <357592.rc2344287729@nixpkgs.nixlore.dev>
References: <357592@nixpkgs.nixlore.dev> <357592.rc2344287729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357592#discussion_r2344473714
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubles/default.nix b/pkgs/development/python-modules/doubles/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-7yygZ00H2eIGuI/E0dh0j30hicJKBhCqyagY6XAJTCA=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ six ];
> +
> +  # Tests are broken with pytest 8 and recent Python versions

thanks for the tip, I was indeed able to run most tests now. Still had to disable a few, but now most tests actually run.
