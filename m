From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: 2.9.2 -> 3.0
Date: Mon, 15 Jul 2024 13:25:22 +0000
Message-ID: <326585.rc1677828713@nixpkgs.nixlore.dev>
In-Reply-To: <326585.patch.2b6b0c2a8755@nixpkgs.nixlore.dev>
References: <326585@nixpkgs.nixlore.dev> <326585.patch.2b6b0c2a8755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326585#discussion_r1677828713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
> @@ -6,43 +6,52 @@
>    configparser,
>    distro,
>    fetchFromGitHub,
> +  fetchpatch,

unused?
