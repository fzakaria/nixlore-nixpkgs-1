From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.google-cloud-artifact-registry: 1.11.1 -> 1.11.2
Date: Fri, 23 Feb 2024 20:58:04 +0000
Message-ID: <290961.rc1501158895@nixpkgs.nixlore.dev>
In-Reply-To: <290961.patch.d93fb37c335a@nixpkgs.nixlore.dev>
References: <290961@nixpkgs.nixlore.dev> <290961.patch.d93fb37c335a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290961#discussion_r1501158895
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
> @@ -1,27 +1,38 @@
> [...]
>  , grpc-google-iam-v1
> -, lib
> +, proto-plus
> +, protobuf
>  , pytestCheckHook
>  , pythonOlder
> +, setuptools
>  }:

nit: let's keep these alphabetical
