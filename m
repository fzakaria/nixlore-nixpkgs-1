From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Thu, 19 Sep 2024 21:03:02 +0000
Message-ID: <343101.rc1767593929@nixpkgs.nixlore.dev>
In-Reply-To: <343101.rc1767545981@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.rc1767545981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1767593929
X-GitHub-Login: mapperfr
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
> +  runCommand,

Another leftover from the test! Late night test I guess...
