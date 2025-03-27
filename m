From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.reflex: 0.7.4a0 -> 0.7.5
Date: Thu, 27 Mar 2025 17:51:54 +0000
Message-ID: <392890.rc2017306379@nixpkgs.nixlore.dev>
In-Reply-To: <392890.patch.df481d6d9499@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev> <392890.patch.df481d6d9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890#discussion_r2017306379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +  pytestFlagsArray = [ "tests/" ];
> +
> +  pythonImportCheck = [ "granian" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
This is not needed for python packages. It is the default.
