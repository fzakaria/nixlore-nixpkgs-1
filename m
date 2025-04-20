From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.benqprojector: init at 0.1.3
Date: Sun, 20 Apr 2025 06:11:01 +0000
Message-ID: <400094.rc2051644428@nixpkgs.nixlore.dev>
In-Reply-To: <400094.rc2051622861@nixpkgs.nixlore.dev>
References: <400094@nixpkgs.nixlore.dev> <400094.rc2051622861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400094#discussion_r2051644428
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/benqprojector/default.nix b/pkgs/development/python-modules/benqprojector/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "benqprojector";
> +  version = "0.1.6";
> +  pyproject = true;
> +
> +  src = fetchPypi {

@dotlambda For what reason, performance? If that's a general rule, it could be mentioned here: https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines
