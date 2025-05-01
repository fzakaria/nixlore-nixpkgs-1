From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Thu, 01 May 2025 05:01:36 +0000
Message-ID: <403166.rc2069853491@nixpkgs.nixlore.dev>
In-Reply-To: <403166.rc2069799032@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.rc2069799032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2069853491
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +  pname = "dspy";
> +  version = "2.6.22";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "stanfordnlp";
> +    repo = "dspy";
> +    rev = "refs/tags/${version}";

Ahh, I'd misread your suggestion as `rev = version`. Makes sense, fixed now.
