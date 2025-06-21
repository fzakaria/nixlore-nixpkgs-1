From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.control: init at 0.10.1
Date: Sat, 21 Jun 2025 09:36:56 +0000
Message-ID: <417209.c2993488223@nixpkgs.nixlore.dev>
In-Reply-To: <417209@nixpkgs.nixlore.dev>
References: <417209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417209#issuecomment-2993488223
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the package should be renamed to `control` to match PyPI per the [guidelines](https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines):
> Attribute names in `python-packages.nix` as well as `pname`s should match the library’s name on PyPI, but be normalized according to PEP 0503.
