From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 12 Sep 2025 05:31:18 +0000
Message-ID: <377405.rc2343015373@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc2338571796@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc2338571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2343015373
X-GitHub-Login: PrestonHager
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

Tag was not working for the main branch, and the latest revision is out dated from the main branch which has a PR previously mentioned in here.
