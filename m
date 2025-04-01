From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Tue, 01 Apr 2025 10:13:56 +0000
Message-ID: <394560.rc2022567502@nixpkgs.nixlore.dev>
In-Reply-To: <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2022567502
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "decora_wifi";
> +    inherit version;
> +    hash = "sha256-BIQssxEpwCIyj5z0N2ev9cJr/y907g0Lb7h5iD9dApM=";
> +  };
> +

```suggestion

  build-system = [
    setuptools
  ];

```
