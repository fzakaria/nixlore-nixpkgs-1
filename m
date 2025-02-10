From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Mon, 10 Feb 2025 15:00:54 +0000
Message-ID: <376129.rc1949262746@nixpkgs.nixlore.dev>
In-Reply-To: <376129.rc1948781505@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.rc1948781505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1949262746
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pytorch";
> +    repo = "torcheval";
> +    rev = "f1bc22fc67ec2c77ee519aa4af8079f4fdaa41bb";

Please, add this comment to give some context.
