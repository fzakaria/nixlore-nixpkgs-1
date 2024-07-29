From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Mon, 29 Jul 2024 17:06:45 +0000
Message-ID: <329403.rc1695573756@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.5daabc568f91@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.5daabc568f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1695573756
X-GitHub-Login: renesat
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

Maybe this also need to move inside python-modules (http://docs.datalad.org/projects/gooey/en/latest/modref.html). And add application using `toPythonApplication`  (https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function). I think it's also needed for `datalad`.
