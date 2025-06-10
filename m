From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Tue, 10 Jun 2025 18:13:28 +0000
Message-ID: <377405.rc2138513494@nixpkgs.nixlore.dev>
In-Reply-To: <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2138513494
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "lintrunner";
> +  version = "0.12.7";
> +  pyproject = true;
> +
> +  # NOTE: there is a PR open on the upstream repository for the Cargo.lock file.

Maybe fetchpatch is a better option here.
