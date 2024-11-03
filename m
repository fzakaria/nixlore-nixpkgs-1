From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependabot-cli: 1.41.0 -> 1.57.0, pin image dependencies
Date: Sun, 03 Nov 2024 19:55:05 +0000
Message-ID: <352866.rc1827054695@nixpkgs.nixlore.dev>
In-Reply-To: <352866.patch.393342adfe7b@nixpkgs.nixlore.dev>
References: <352866@nixpkgs.nixlore.dev> <352866.patch.393342adfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352866#discussion_r1827054695
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
> @@ -5,10 +5,37 @@
>    installShellFiles,
>    lib,
>    testers,
> +  dockerTools,
> +  makeWrapper,

Nit: These should be sorted alphabetically with the rest.
