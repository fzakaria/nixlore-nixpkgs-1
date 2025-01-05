From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.copykitten: init at 1.2.3
Date: Sun, 05 Jan 2025 11:36:42 +0000
Message-ID: <368748.rc1903251827@nixpkgs.nixlore.dev>
In-Reply-To: <368748.rc1903188874@nixpkgs.nixlore.dev>
References: <368748@nixpkgs.nixlore.dev> <368748.rc1903188874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368748#discussion_r1903251827
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/copykitten/default.nix b/pkgs/development/python-modules/copykitten/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "copykitten";
> +  version = "1.2.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Klavionik";
> +    repo = pname;

I also switched to using a literal string for `pythonImportsCheck`
