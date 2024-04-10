From: "samrose" <samrose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Supabase py
Date: Wed, 10 Apr 2024 13:19:08 +0000
Message-ID: <302714.rc1559424409@nixpkgs.nixlore.dev>
In-Reply-To: <302714.rc1558361120@nixpkgs.nixlore.dev>
References: <302714@nixpkgs.nixlore.dev> <302714.rc1558361120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302714#discussion_r1559424409
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase_auth/default.nix b/pkgs/development/python-modules/supabase_auth/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, pkgs
> +, python3Packages
> +, fetchPypi
> +, poetry-core
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "gotrue";

@risicle it's had a recent name change, but I guess we'd want to use the name as found pypi, so I'll revise. Thanks!
