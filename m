From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stem: init at 1.8.2
Date: Mon, 01 Apr 2024 04:08:12 +0000
Message-ID: <300570.rc1545943795@nixpkgs.nixlore.dev>
In-Reply-To: <300570@nixpkgs.nixlore.dev>
References: <300570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300570#discussion_r1545943795
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stem/package.nix b/pkgs/by-name/st/stem/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +
> +  dontUseSetuptoolsCheck = true;
> +
> +  meta = with lib; {
> +    description = "Stem is a Python controller library for Tor.";

description must not end with a period
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
