From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] niimprint: init at 0.1.0
Date: Wed, 21 May 2025 22:22:42 +0000
Message-ID: <409562.rc2101269573@nixpkgs.nixlore.dev>
In-Reply-To: <409562.r2859261823@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev> <409562.r2859261823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562#discussion_r2101269573
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/niimprint/default.nix b/pkgs/applications/printing/niimprint/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "niimprint";
> +  version = "0.1.0"; # Keep in sync with pyproject.toml
> +

```suggestion
  pyproject = true;

```
