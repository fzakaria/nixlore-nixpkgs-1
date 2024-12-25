From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fertilizer: init at 0.3.0
Date: Wed, 25 Dec 2024 04:21:06 +0000
Message-ID: <366988.rc1897091645@nixpkgs.nixlore.dev>
In-Reply-To: <366988.rc1897082492@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev> <366988.rc1897082492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988#discussion_r1897091645
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    bencoder
> +    colorama
> +    flask
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "fertilizer" ];
> +

Ah yeah, forgot to add the hook, thanks :-)
