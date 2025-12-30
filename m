From: "Anderssorby" <Anderssorby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 30 Dec 2025 22:13:29 +0000
Message-ID: <415364.rc2653990364@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653089051@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653089051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2653990364
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diastatic-malt/default.nix b/pkgs/development/python-modules/diastatic-malt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    astunparse
> +    gast
> +    termcolor
> +  ];
> +
> +  pythonImportsCheck = [ "malt" ];
> +

Pytests are broken for this because they depend on removed package imp.
https://docs.python.org/3/library/imp.html
