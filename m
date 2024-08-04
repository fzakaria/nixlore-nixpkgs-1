From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Sun, 04 Aug 2024 15:52:51 +0000
Message-ID: <284361.rc1703271809@nixpkgs.nixlore.dev>
In-Reply-To: <284361.rc1703251167@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.rc1703251167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703271809
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,2 @@
> +{python3Packages}:
> +with python3Packages; toPythonApplication (multiqc.override {buildApplication = true;})

MultiQC is primarily used as a CLI app, but you can also import it as a Python package to use it in a Python script.

Just copied an example I found in fastapi-cli.
