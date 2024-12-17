From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 06:48:36 +0000
Message-ID: <365681.rc1887984135@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887984135
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cobble/default.nix b/pkgs/development/python-modules/cobble/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "cobble";
> +  version = "0.1.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mwilliamson";
> +    repo = "python-cobble";
> +    rev = version;

Please, use the brand new `tag = version;` logic.
