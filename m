From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Sun, 11 Aug 2024 10:07:23 +0000
Message-ID: <333086.rc1712953639@nixpkgs.nixlore.dev>
In-Reply-To: <333086.rc1712951646@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev> <333086.rc1712951646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#discussion_r1712953639
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/senf/default.nix b/pkgs/development/python-modules/senf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = with lib; {
> +    description = "Consistent filename handling for all Python versions and platforms";
> +    homepage = "https://senf.readthedocs.io/en/latest/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cab404 ];
> +  };
> +
> +}

> 

I like the trailing newline in attrsets :(
