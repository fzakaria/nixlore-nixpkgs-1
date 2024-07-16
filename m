From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic-exporter: init at 0.2.5
Date: Tue, 16 Jul 2024 09:17:43 +0000
Message-ID: <290452.rc1679049089@nixpkgs.nixlore.dev>
In-Reply-To: <290452.patch.69f015e4f4b2@nixpkgs.nixlore.dev>
References: <290452@nixpkgs.nixlore.dev> <290452.patch.69f015e4f4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290452#discussion_r1679049089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix b/pkgs/by-name/pr/prometheus-borgmatic-exporter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytestCheckHook
> +    pytest-mock
> +  ];
> +
> +  propagatedBuildInputs =
> +    [ borgmatic ]
> +    ++ (with python3Packages; [
> +      poetry-core

poetry-core is a build time only dependency
