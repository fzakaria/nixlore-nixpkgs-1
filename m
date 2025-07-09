From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Wed, 09 Jul 2025 00:41:34 +0000
Message-ID: <419739.rc2193678174@nixpkgs.nixlore.dev>
In-Reply-To: <419739.rc2193625672@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.rc2193625672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2193678174
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfquery/default.nix b/pkgs/development/python-modules/pdfquery/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pyquery,
> +  roman,
> +  six,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pdfquery";
> +  version = "0.4.3";

Doing so breaks the build for me. I know the manual says that pyproject will fall back to setuptools, but it doesn't seem to work and I was unable to track down why.
