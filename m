From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 30 Jul 2024 09:36:59 +0000
Message-ID: <329403.rc1696658113@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1695573756@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1695573756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1696658113
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datalad-gooey/package.nix b/pkgs/by-name/da/datalad-gooey/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  fetchFromGitHub,
> +  darwin,
> +  stdenv,
> +  git-annex,
> +  qt6,
> +}:
> +
> +python3.pkgs.buildPythonApplication {

done
