From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docs: fix typo
Date: Thu, 09 Jan 2025 17:00:19 +0000
Message-ID: <372394.rc1909168419@nixpkgs.nixlore.dev>
In-Reply-To: <372394.rc1908952993@nixpkgs.nixlore.dev>
References: <372394@nixpkgs.nixlore.dev> <372394.rc1908952993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372394#discussion_r1909168419
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
> @@ -726,7 +726,7 @@ def tty_matches(last: bool) -> bool:
>              retry(tty_matches, timeout)
>  
>      def send_chars(self, chars: str, delay: float | None = 0.01) -> None:
> -        """
> +        r"""

ok that makes sense
