From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sat, 05 Apr 2025 19:49:27 +0000
Message-ID: <396406.rc2029956353@nixpkgs.nixlore.dev>
In-Reply-To: <396406.rc2029954739@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev> <396406.rc2029954739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#discussion_r2029956353
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "colcon-core";
> +  version = "0.19.0";
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-core";
> +    rev = "f1d3055b2c39abb7b6e272c1cafbaf95780fd9a7";

I really think it's better if we just take the reverence of the latest commit.
