From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 19:37:55 +0000
Message-ID: <371541.rc1960467896@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960099307@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960099307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960467896
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beangulp/default.nix b/pkgs/development/python-modules/beangulp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    regex
> +  ];
> +
> +  pythonImportsCheck = [
> +    "beangulp"
> +  ];
> +
> +  meta = {

Where it should point? Repo doesn't have separate changelog file and because it is snapshot version there is no tag release to point to either.
