From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yandex-music
Date: Sun, 10 Aug 2025 14:15:17 +0000
Message-ID: <401199.c3172664511@nixpkgs.nixlore.dev>
In-Reply-To: <401199@nixpkgs.nixlore.dev>
References: <401199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401199#issuecomment-3172664511
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/wkqkikfby8rx61c3m50pyd24vsgp2cjm-source.drv':
┃          specified: sha256-/PpIlje7wXHTEI/ymbPsX3k7uYNKMrcjHrmfnr6QNo4=
┃             got:    sha256-R9RjbjxrBCEN3G9oSmg22SsxKEpzdPCwIRdfe3XrRzU=
```
It is happening again for nixpkgs rev `85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054` (yandex-music-5.61.1)
