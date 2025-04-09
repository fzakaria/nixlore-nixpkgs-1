From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rockcraft: 1.9.0 -> 1.10.0
Date: Wed, 09 Apr 2025 11:20:13 +0000
Message-ID: <397326.rc2035155106@nixpkgs.nixlore.dev>
In-Reply-To: <397326.rc2035136532@nixpkgs.nixlore.dev>
References: <397326@nixpkgs.nixlore.dev> <397326.rc2035136532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397326#discussion_r2035155106
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -53,6 +53,14 @@ python3Packages.buildPythonApplication rec {
>      "test_run_init_django"
>    ];
>  
> +  disabledTestPaths = [
> +    # Relies upon info in the .git directory which is stripped by fetchFromGitHub,

Yeh I'd rather not - it's only this one case and the behaviour it tests is overridden anyway! Thanks though!
