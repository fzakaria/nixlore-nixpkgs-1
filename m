From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Thu, 19 Sep 2024 20:20:51 +0000
Message-ID: <343101.rc1767545759@nixpkgs.nixlore.dev>
In-Reply-To: <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1767545759
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
> @@ -0,0 +1,40 @@
> +{
> +  yq-go,
> +  lib,
> +  numpy,
> +  fetchPypi,

AFAIK nixpkgs always prefer to build from source. It's better for traceability and security purpose (xyz kof kof). Can you use `fetchFromGitHub` (mind the capital H) instead?
