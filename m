From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docs: fix typo
Date: Thu, 09 Jan 2025 14:52:55 +0000
Message-ID: <372394.rc1908952993@nixpkgs.nixlore.dev>
In-Reply-To: <372394.patch.9d2d70bea2f9@nixpkgs.nixlore.dev>
References: <372394@nixpkgs.nixlore.dev> <372394.patch.9d2d70bea2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372394#discussion_r1908952993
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

why do you think raw string docstring is needed here?
tbh there's no need for this because docstring was already displaying `\n` correctly because it was inside backticks which preserve literal characters.
