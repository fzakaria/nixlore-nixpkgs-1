From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 09:38:26 +0000
Message-ID: <280062.rc1457175514@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449450780@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449450780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1457175514
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proj-data/tests.nix b/pkgs/by-name/pr/proj-data/tests.nix
> @@ -0,0 +1,21 @@
> +{ runCommand, proj, proj-data }:
> +
> +let
> +  inherit (proj-data) pname;
> +in
> +runCommand "${pname}-tests" { meta.timeout = 60; }
> +  ''

Good point, done.
