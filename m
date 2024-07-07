From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Sun, 07 Jul 2024 21:36:37 +0000
Message-ID: <310093.rc1667769195@nixpkgs.nixlore.dev>
In-Reply-To: <310093.rc1667495509@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.rc1667495509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1667769195
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,28 @@
> +{ fetchFromGitHub
> +, lib
> +, python3Packages
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "git-autoshare";
> +  version = "1.0.0b6";
> +  pyproject = true;

huh, TIL. thanks!
