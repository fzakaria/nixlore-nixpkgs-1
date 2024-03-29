From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using SDDM with custom themes
Date: Fri, 29 Mar 2024 21:40:37 +0000
Message-ID: <292761.c2027761708@nixpkgs.nixlore.dev>
In-Reply-To: <292761@nixpkgs.nixlore.dev>
References: <292761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292761#issuecomment-2027761708
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/kfjifv45gnmf4yx0b1hsz01ah3xnnsg1-sddm-wrapped.drv' failed with exit code 1;
       last 3 log lines:
       > Error: detected mismatched Qt dependencies:
       >     /nix/store/2mcqdmp7kb8pfkibxsm10z3s94j80s6y-qtbase-6.6.3
       >     /nix/store/62jj0ky87hh1rxrjcz6w44ix2798skc2-qtbase-5.15.12-dev
       For full logs, run 'nix log /nix/store/kfjifv45gnmf4yx0b1hsz01ah3xnnsg1-sddm-wrapped.drv'.
error: 1 dependencies of derivation '/nix/store/bbr1ryr00ps0k6mrm4nxs9az5kwvxgf5-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kxvf6n7j9mcx2iih02niqfx658rwky8f-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n3b6zqnvsg5h2w1a04h8p0lw95byrsh1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w62ja5yx5nb7gr9wm6nn7fd5n8shh5jz-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1yrhaf4ivqnyi84h4yc1vnicn6yiy1il-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hfx1bjp3c29yqsw8bn9j1ai0917zq8sa-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z9gc35w5a5gs7ss1fgpyk2i168xzylwp-nixos-system-pavel-nix-24.05.20240329.0f20cd1.drv' failed to build
```

Well, if I try to downgrade sddm, I get this.
