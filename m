From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Supabase py
Date: Tue, 09 Apr 2024 22:17:59 +0000
Message-ID: <302714.rc1558361120@nixpkgs.nixlore.dev>
In-Reply-To: <302714.patch.79ab59df6056@nixpkgs.nixlore.dev>
References: <302714@nixpkgs.nixlore.dev> <302714.patch.79ab59df6056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302714#discussion_r1558361120
X-GitHub-Login: risicle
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

?
