From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerview: init at 2025.0.4
Date: Fri, 21 Mar 2025 15:50:53 +0000
Message-ID: <389987.rc2007864829@nixpkgs.nixlore.dev>
In-Reply-To: <389987.rc1996634749@nixpkgs.nixlore.dev>
References: <389987@nixpkgs.nixlore.dev> <389987.rc1996634749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389987#discussion_r2007864829
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "powerview";
> +  version = "2025.0.4";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "aniqfakhrul";
> +    repo = "powerview.py";
> +    rev = "main";

There are now [tags](https://github.com/aniqfakhrul/powerview.py/issues/170).
