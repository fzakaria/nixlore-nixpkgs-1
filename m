From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt6.qtmultimedia mingw hostPlatform
Date: Fri, 26 Apr 2024 15:58:37 +0000
Message-ID: <274274.c2079668477@nixpkgs.nixlore.dev>
In-Reply-To: <274274@nixpkgs.nixlore.dev>
References: <274274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274274#issuecomment-2079668477
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build "github:nixos/nixpkgs/e07f1962864dd6df9944972366cc33888126d590#pkgs.pkgsCross.mingw32.qt6.qtmultimedia"
```
Builds qt6.qtmultimedia for mingw32. Thank you @Artturin, @bjornfor, @NickCao, @wegank, @SuperSandro2000, @ajs124, @Ericson2314, @alyssais, @L-as, @LunNova, @afh, @delroth, @AndersonTorres, @Mindavi, @vcunat, @jopejoe1, @Atemu, @arthsmn, @symphorien, @superherointj, and anyone else I forgot to mention, for helping with reviews. My experience of contributing to nixpkgs was very positive, and it's thanks to all you incredibly bright and generous people.

Closing as resolved.
