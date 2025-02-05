From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-beam: 2.61.0 -> 2.62.0
Date: Wed, 05 Feb 2025 08:30:21 +0000
Message-ID: <379201.rc1942437159@nixpkgs.nixlore.dev>
In-Reply-To: <379201.patch.6e5f23d1e057@nixpkgs.nixlore.dev>
References: <379201@nixpkgs.nixlore.dev> <379201.patch.6e5f23d1e057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379201#discussion_r1942437159
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -175,6 +188,132 @@ buildPythonPackage rec {
>      "apache_beam/typehints/typed_pipeline_test.py"
>      "apache_beam/coders/fast_coders_test.py"
>      "apache_beam/dataframe/schemas_test.py"
> +
> +    # Fails with TypeError: cannot pickle 'EncodedFile' instances

Have you opened an issue for these ones too ?
