From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.ossapi: init at 5.2.1
Date: Thu, 19 Jun 2025 12:08:11 +0000
Message-ID: <412122.rc2156859307@nixpkgs.nixlore.dev>
In-Reply-To: <412122.patch.5e1e35996b90@nixpkgs.nixlore.dev>
References: <412122@nixpkgs.nixlore.dev> <412122.patch.5e1e35996b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412122#discussion_r2156859307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-utils/default.nix b/pkgs/development/python-modules/typing-utils/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  optional-dependencies = {
> +    test = [ pytest ];
> +  };
> +

`tests`/`develop`/`ci` optional dependencies are not worth adding.
