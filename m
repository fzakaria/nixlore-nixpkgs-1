From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsdns: init at 1.2.1
Date: Mon, 07 Apr 2025 15:59:11 +0000
Message-ID: <396558.rc2031558884@nixpkgs.nixlore.dev>
In-Reply-To: <396558.rc2031537058@nixpkgs.nixlore.dev>
References: <396558@nixpkgs.nixlore.dev> <396558.rc2031537058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396558#discussion_r2031558884
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letsdns/package.nix b/pkgs/by-name/le/letsdns/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # These tests require private upstream certificates
> +    "tests/test_action.py"
> +  ];
> +
> +  env = {
> +    UNITTEST_CONF = "tests/citest.conf";
> +  };
> +

Yep that is the project. If you add this to the package it will generate a pr by `r-ryantm` when the package gets updated upstream that you can merge without a committers help.
