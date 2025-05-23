From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: cs50 (python package)
Date: Fri, 23 May 2025 18:03:07 +0000
Message-ID: <410233.c2905376167@nixpkgs.nixlore.dev>
In-Reply-To: <410233@nixpkgs.nixlore.dev>
References: <410233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2905376167
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work for me:
```python
[nix-shell:~/Documents/nixpkgs]$ python
Python 3.13.3 (main, Apr  8 2025, 13:54:08) [GCC 14.2.1 20250322] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import cs50
>>> cs50.get_int('test: ')
test: 50
50
```
