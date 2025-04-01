From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.reflex: 0.7.4a0 -> 0.7.5
Date: Tue, 01 Apr 2025 09:28:57 +0000
Message-ID: <392890.rc2022497884@nixpkgs.nixlore.dev>
In-Reply-To: <392890.patch.df481d6d9499@nixpkgs.nixlore.dev>
References: <392890@nixpkgs.nixlore.dev> <392890.patch.df481d6d9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392890#discussion_r2022497884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  preCheck = ''
> +    # collides with the one installed in $out
> +    rm -rf granian/
> +  '';
> +
> +  # needed for checks
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +

```suggestion

  __darwinAllowLocalNetworking = true;

```
