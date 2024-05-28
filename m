From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexminted: init at 0.1.0b2
Date: Tue, 28 May 2024 13:48:08 +0000
Message-ID: <315336.rc1617280970@nixpkgs.nixlore.dev>
In-Reply-To: <315336.patch.894459e68fe5@nixpkgs.nixlore.dev>
References: <315336@nixpkgs.nixlore.dev> <315336.patch.894459e68fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315336#discussion_r1617280970
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexminted/package.nix b/pkgs/by-name/la/latexminted/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    setuptools
> +  ];
> +
> +  pythonPath = with python3Packages; [
> +    pygments
> +    latex2pydata
> +  ];
> +

What about a `testVersion`?
