From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: use absolute library install names on Darwin
Date: Thu, 07 Nov 2024 05:03:31 +0000
Message-ID: <354125.c2461325414@nixpkgs.nixlore.dev>
In-Reply-To: <354125@nixpkgs.nixlore.dev>
References: <354125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354125#issuecomment-2461325414
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
emily@darwin01 ~ % nix run github:NixOS/nixpkgs/pull/354125/merge'#'python3
Python 3.12.7 (main, Oct  1 2024, 02:05:46) [Clang 16.0.6 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import _decimal
>>> _decimal.Decimal(123) * _decimal.Decimal(456)
Decimal('56088')
```
