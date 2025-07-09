From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 16:18:27 +0000
Message-ID: <423642.rc2195442156@nixpkgs.nixlore.dev>
In-Reply-To: <423642.rc2193888787@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.rc2193888787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2195442156
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -151,6 +151,7 @@
>    withQrencode ? true,
>    withRemote ? !stdenv.hostPlatform.isMusl,
>    withResolved ? true,
> +  withRun0 ? false,

Also when invoked as `run0`, systemd-run uses the systemd-run0 pam service rather than its usual one, so its more than just an alias.
