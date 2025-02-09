From: "ollyfg" <ollyfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-modules.appengine-python-standard: init
Date: Sun, 09 Feb 2025 05:45:31 +0000
Message-ID: <380457.rc1948013993@nixpkgs.nixlore.dev>
In-Reply-To: <380457.patch.1d55a4e298de@nixpkgs.nixlore.dev>
References: <380457@nixpkgs.nixlore.dev> <380457.patch.1d55a4e298de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380457#discussion_r1948013993
X-GitHub-Login: ollyfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appengine-python-standard/default.nix b/pkgs/development/python-modules/appengine-python-standard/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "GoogleCloudPlatform";
> +    repo = "appengine-python-standard";
> +    tag = version;
> +    hash = "sha256-DpO+dc5KX07SaYd7FPPHfcj4ls78EX3/DXYwRzzCuwU=";
> +  };
> +
> +  # Module has no test
> +  doCheck = false;

Thanks!
