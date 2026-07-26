From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zeronet to Zeronet-conservancy
Date: Sun, 26 Jul 2026 17:10:57 +0000
Message-ID: <288346.c5084529091@nixpkgs.nixlore.dev>
In-Reply-To: <288346@nixpkgs.nixlore.dev>
References: <288346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288346#issuecomment-5084529091
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened, but it appears that there are strange errors in the console:

```
Jul 26 18:07:53 algorab systemd[1]: Started zeronet.
Jul 26 18:07:53 algorab zeronet[134205]: /nix/store/jja5kj6mmhdkpm5gxl55ji8pwlq1hplf-zeronet-conservancy-0.7.10/share/greet.py:29: SyntaxWarning: invalid escape sequence '\|'
Jul 26 18:07:53 algorab zeronet[134205]:   console = Console()
Jul 26 18:07:53 algorab zeronet[134205]: |||   . . _  _._|_     _. . . _ .__ _.. _.  . __.. _  __.  .
Jul 26 18:07:53 algorab zeronet[134205]: |||  //\|/ |/_| |  == /  / \|/ |(  /_||/ |  | __||/ |/   \_|
Jul 26 18:07:53 algorab zeronet[134205]: |||  \_/|  |\_  |.    \__\_/|  |_) \_ |   \/ |__||  |\__ _/
Jul 26 18:07:53 algorab zeronet[134205]: |||
Jul 26 18:07:53 algorab zeronet[134205]: |||  v0.7.10
Jul 26 18:07:53 algorab zeronet[134205]: /nix/store/jja5kj6mmhdkpm5gxl55ji8pwlq1hplf-zeronet-conservancy-0.7.10/share/src/Crypt/ed25519.py:67: SyntaxWarning: invalid escape sequence '\m'
Jul 26 18:07:53 algorab zeronet[134205]:   """$= z^{-1} \mod q$, for z != 0"""
```
