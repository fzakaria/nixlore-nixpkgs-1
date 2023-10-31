From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.polars: 0.18.13 -> 0.19.12
Date: Tue, 31 Oct 2023 12:51:50 +0000
Message-ID: <264373.c1787159812@nixpkgs.nixlore.dev>
In-Reply-To: <264373@nixpkgs.nixlore.dev>
References: <264373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264373#issuecomment-1787159812
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built and import it via `polars.polars` (on `aarch64-darwin`):

```
[nix-shell:~/nixpkgs]$ nix-shell -p python3 -p python3.pkgs.polars --run bash
Florians-Air:nixpkgs flokli$ python3
Python 3.10.12 (main, Sep 17 2023, 17:18:18) [Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import polars.polars
>>> polars.__version__
'0.19.12'
>>> 
```
