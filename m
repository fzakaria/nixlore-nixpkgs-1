From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.torch-xla: init at 2.1.0
Date: Mon, 05 Feb 2024 11:10:29 +0000
Message-ID: <286340.rc1478018367@nixpkgs.nixlore.dev>
In-Reply-To: <286340.rc1477576065@nixpkgs.nixlore.dev>
References: <286340@nixpkgs.nixlore.dev> <286340.rc1477576065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286340#discussion_r1478018367
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloud-tpu-client/default.nix b/pkgs/development/python-modules/cloud-tpu-client/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pythonOlder
> +, absl-py
> +, google-api-python-client
> +, oauth2client
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cloud-tpu-client";

Sorry is `google-cloud-tpu` a package in Nix somewhere?
