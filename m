From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 17:23:37 +0000
Message-ID: <343038.rc1767319205@nixpkgs.nixlore.dev>
In-Reply-To: <343038.rc1767311608@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.rc1767311608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1767319205
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "0.08";
> +
> +  src = fetchFromGitHub {
> +    owner = "m1dugh";
> +    repo = "msi-ec";
> +    rev = "60aad95e2c8948140232f4c4d70f4ceba821d5a5";
> +    hash = "sha256-qgM4KeGoLvbVsii5YR3GTGi2MVlU+JeArzEoA+6A3a0=";
> +  };

There is still a PR running on the original repo, I intend to change it as soon as the PR is approved
