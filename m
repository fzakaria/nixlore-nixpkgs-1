From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] annextimelog: init at 0.13.1
Date: Sun, 07 Apr 2024 08:00:48 +0000
Message-ID: <279322.rc1554841282@nixpkgs.nixlore.dev>
In-Reply-To: <279322.patch.be1946ac2147@nixpkgs.nixlore.dev>
References: <279322@nixpkgs.nixlore.dev> <279322.patch.be1946ac2147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279322#discussion_r1554841282
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annextimelog/package.nix b/pkgs/by-name/an/annextimelog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +, python3
> +, fetchFromGitLab
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "annextimelog";
> +  version = "0.13.1";
> +  format = "pyproject";

no need to action just for education purpose

`pyproject = true`
