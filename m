From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 23 Dec 2025 21:19:00 +0000
Message-ID: <415364.rc2644281750@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2147804664@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2147804664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2644281750
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane-lightning/default.nix b/pkgs/development/python-modules/pennylane-lightning/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  build-system = [
> +    cmake
> +    pybind11
> +    ninja
> +    setuptools
> +  ];
> +

This has been fixed now. I had to rely on the binary release of pennylane-lightning for now.
