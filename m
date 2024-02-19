From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.frozenlist: 1.4.0 -> 1.4.1
Date: Mon, 19 Feb 2024 06:33:22 +0000
Message-ID: <274934.c1951791273@nixpkgs.nixlore.dev>
In-Reply-To: <274934@nixpkgs.nixlore.dev>
References: <274934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274934#issuecomment-1951791273
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the [build](https://hydra.nixos.org/build/250237298) of `python312Packages.frozenlist` with
```
ERROR Missing dependencies:
        Cython>=3.0.0b3
```
