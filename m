From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Thu, 27 Mar 2025 09:23:41 +0000
Message-ID: <393351.rc2016045691@nixpkgs.nixlore.dev>
In-Reply-To: <393351.rc2015016027@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.rc2015016027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2016045691
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    jinja2
> +    pydantic
> +    starlette
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "cadwyn" ];
> +

Adding it I had to add more dependencies and one more package from the same developer and also to cherry pick the commit from #393328
