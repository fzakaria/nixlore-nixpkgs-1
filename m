From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 12 Sep 2025 15:56:50 +0000
Message-ID: <377405.rc2344680144@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc2338571796@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc2338571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2344680144
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "lintrunner";
> +  version = "0.12.7";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "suo";
> +    repo = "lintrunner";
> +    rev = "main";

What is wrong with `rev = "f05b0a3f56fbc183b11347a2a879e2009fc982b7";`?
