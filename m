From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kestra: init at 0.20.0
Date: Mon, 13 Jan 2025 15:36:35 +0000
Message-ID: <365630.rc1913391477@nixpkgs.nixlore.dev>
In-Reply-To: <365630.rc1913242074@nixpkgs.nixlore.dev>
References: <365630@nixpkgs.nixlore.dev> <365630.rc1913242074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365630#discussion_r1913391477
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dependencies = [
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [
> +    "kestra"
> +  ];
> +

They are in the Github repository: https://github.com/kestra-io/libs/tree/main/python/src/test

-> use fetchFromGitHub instead of fetchPypi.

You cannot do downloads in the checkPhase.
