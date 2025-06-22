From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 22 Jun 2025 12:32:37 +0000
Message-ID: <415364.rc2160332031@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2147804664@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2147804664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2160332031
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

The pennylane-lightning package is currently broken. I was wondering if I should keep it and leave it for someone else to fix or delete it.
