From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Sun, 04 Aug 2024 16:00:05 +0000
Message-ID: <284361.rc1703275044@nixpkgs.nixlore.dev>
In-Reply-To: <284361.rc1703251167@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.rc1703251167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703275044
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,2 @@
> +{python3Packages}:
> +with python3Packages; toPythonApplication (multiqc.override {buildApplication = true;})

Discoverability? 

That does work yes, but the majority of users will use it as a CLI app, which is why I started it as a PR for that.

https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=fastapi

Happy to cut it out if that's the final verdict, I'm just struggling to see whether this is an opinion or a requirement of nixpkgs.
