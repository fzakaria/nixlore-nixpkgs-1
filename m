From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Sat, 05 Oct 2024 16:53:03 +0000
Message-ID: <343038.rc1788645252@nixpkgs.nixlore.dev>
In-Reply-To: <343038.rc1767311608@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.rc1767311608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1788645252
X-GitHub-Login: tomodachi94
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

I'm hesitant to use a fork, especially since the upstream appears to be maintained and [the upstream PR in question which originates from this fork](https://github.com/BeardOverflow/msi-ec/pull/162) has some unresolved change requests from the maintainer.
