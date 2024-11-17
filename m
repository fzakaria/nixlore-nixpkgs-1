From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 21:27:19 +0000
Message-ID: <356803.c2481599160@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2481599160
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh and I have a different store path than you:
```
nix-build -A python311Packages.dns
/nix/store/qh1ql2bp14yg0wyjcf16sgbc0l501has-python3.11-dnspython-2.6.1
```
so somewhere your derivation (or the inputs for that derivation) must be different from mine
