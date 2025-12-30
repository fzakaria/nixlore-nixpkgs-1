From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 30 Dec 2025 22:12:36 +0000
Message-ID: <415364.rc2653987902@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2147800609@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2147800609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2653987902
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autoray/default.nix b/pkgs/development/python-modules/autoray/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  build-system = [
> +    hatchling
> +    hatch-vcs
> +  ];
> +
> +  doCheck = true;
> +

Test are added and working.
