From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram: fix build
Date: Fri, 10 Nov 2023 21:25:51 +0000
Message-ID: <266730.rc1389938027@nixpkgs.nixlore.dev>
In-Reply-To: <266730.rc1389930809@nixpkgs.nixlore.dev>
References: <266730@nixpkgs.nixlore.dev> <266730.rc1389930809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266730#discussion_r1389938027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegram-text/default.nix b/pkgs/development/python-modules/telegram-text/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python markup module for Telegram messenger";

Please the `downloadPage` as well, I want to be able to reach the source repository directly.
