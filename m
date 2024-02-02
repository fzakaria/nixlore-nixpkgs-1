From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyemvue: init at 0.18.0
Date: Fri, 02 Feb 2024 01:36:24 +0000
Message-ID: <278804.rc1475410619@nixpkgs.nixlore.dev>
In-Reply-To: <278804.rc1475377436@nixpkgs.nixlore.dev>
References: <278804@nixpkgs.nixlore.dev> <278804.rc1475377436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278804#discussion_r1475410619
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemvue/default.nix b/pkgs/development/python-modules/pyemvue/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    requests
> +    dateutil
> +    python-jose
> +    pycognito
> +    typing-extensions

Thanks! I am not sure why I added python-jose, but how did you produce the report that was included? It looks like it lists the actual imports versus what was specified.
