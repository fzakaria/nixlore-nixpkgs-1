From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinxcontrib-jinjadomain: init at 0.5.1
Date: Mon, 19 Aug 2024 14:14:16 +0000
Message-ID: <335822.rc1721863773@nixpkgs.nixlore.dev>
In-Reply-To: <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
References: <335822@nixpkgs.nixlore.dev> <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335822#discussion_r1721863773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "sphinxcontrib-jinjadomain";
> +  version = "0.5.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "offlinehacker";
> +    repo = "sphinxcontrib.jinjadomain";
> +    rev = "0832979a36512043d12f8351b1526ad6432f5df5";

should be
```suggestion
    rev = "refs/tags/v${version}";
```
or so
