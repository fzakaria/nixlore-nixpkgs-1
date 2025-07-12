From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{r,s,t}*: migrate to pyproject = true
Date: Sat, 12 Jul 2025 16:58:18 +0000
Message-ID: <424631.rc2202822301@nixpkgs.nixlore.dev>
In-Reply-To: <424631.patch.7d571a936cfc@nixpkgs.nixlore.dev>
References: <424631@nixpkgs.nixlore.dev> <424631.patch.7d571a936cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424631#discussion_r2202822301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3bro/package.nix b/pkgs/by-name/s3/s3bro/package.nix
> @@ -7,13 +7,15 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      hash = "sha256-+OqcLbXilbY4h/zRAkvRd8taVIOPyiScOAcDyPZ4RUw=";
>    };
>  
> +  build-system = with python3.pkgs; [ setuptools ];
> +
>    propagatedBuildInputs = with python3.pkgs; [

`dependencies`?
