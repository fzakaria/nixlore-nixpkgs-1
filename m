From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{lineedit,rchitect,radian}: Add passthru.updateScript
Date: Wed, 26 Jun 2024 14:14:26 +0000
Message-ID: <322411.c2191822048@nixpkgs.nixlore.dev>
In-Reply-To: <322411@nixpkgs.nixlore.dev>
References: <322411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322411#issuecomment-2191822048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is unnecessary, the package already have the default update script

```
nix-repl> pkgs.python3.pkgs.lineedit.passthru.updateScript
[
«derivation /nix/store/kz1imy0nic98yzcyydnym8qxmfvf79dx-update-python-libraries.drv»
  "/home/sandro/src/nixpkgs/pkgs/development/python-modules/lineedit/default.nix"
]
```
