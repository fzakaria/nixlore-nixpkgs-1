From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Fri, 29 Mar 2024 17:37:54 +0000
Message-ID: <293107.rc1544723453@nixpkgs.nixlore.dev>
In-Reply-To: <293107.rc1544721772@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.rc1544721772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1544723453
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  propagatedBuildInputs = [
> +    cloudpickle
> +    jinja2
> +    psutil
> +    pynvml
> +    rich
> +  ];
> +

Done
