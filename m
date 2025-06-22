From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Sun, 22 Jun 2025 12:40:13 +0000
Message-ID: <415364.rc2160333873@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2147804664@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2147804664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2160333873
X-GitHub-Login: Aleksanaa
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

Why do you want to add a broken package? And add it without any notice? Do I have to confirm which other packages are broken one by one myself?
