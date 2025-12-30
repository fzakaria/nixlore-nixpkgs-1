From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 30 Dec 2025 14:29:33 +0000
Message-ID: <415364.rc2653126824@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653083357@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653083357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2653126824
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy-openblas32/default.nix b/pkgs/development/python-modules/scipy-openblas32/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    changelog = "https://github.com/MacPython/openblas-libs/releases/tag/${version}";
> +    description = "Provides OpenBLAS for python packaging";
> +    homepage = "https://github.com/MacPython/openblas-libs";
> +    license = lib.licenses.bsd2;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

I don't have a good way to test it, but it should work.
