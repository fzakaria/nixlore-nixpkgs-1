From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.torchbench: 0.0.31
Date: Sat, 19 Oct 2024 01:02:24 +0000
Message-ID: <349472.rc1807132033@nixpkgs.nixlore.dev>
In-Reply-To: <349472.patch.9e79075ad9f6@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev> <349472.patch.9e79075ad9f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472#discussion_r1807132033
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  cloudpickle,
> +  typing-extensions,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "submitit";
> +  version = "1.2.0";

This release is three years old. Is there any reason not to use the latest 1.5.2?
