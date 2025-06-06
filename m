From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newelle: init at 0.9.7
Date: Fri, 06 Jun 2025 11:32:22 +0000
Message-ID: <409626.rc2132029820@nixpkgs.nixlore.dev>
In-Reply-To: <409626.patch.e54fd3c32a37@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev> <409626.patch.e54fd3c32a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626#discussion_r2132029820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/newspaper3k/default.nix b/pkgs/development/python-modules/newspaper3k/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pillow
> +    tldextract
> +    lxml
> +    lxml-html-clean
> +    beautifulsoup4
> +    python-dateutil
> +  ];
> +

`unittestCheckHook`? https://github.com/codelucas/newspaper/blob/master/tests/unit_tests.py

https://nixos.org/manual/nixpkgs/unstable/#using-unittestcheckhook
