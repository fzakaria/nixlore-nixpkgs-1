From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.mkKdeDerivation: move Qt Designer plugins out of $dev
Date: Fri, 26 Apr 2024 07:15:37 +0000
Message-ID: <305807.r2024283156@nixpkgs.nixlore.dev>
In-Reply-To: <305807@nixpkgs.nixlore.dev>
References: <305807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305807#pullrequestreview-2024283156
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes at least one breakage:

```
error: builder for '/nix/store/3q3z00wc1x5ks1imz3mqw3b718b94935-breeze-grub-6.0.4.drv' failed to produce output path for output 'devtools' at '/nix/store/3q3z00wc1x5ks1imz3mqw3b718b94935-breeze-grub-6.0.4.drv.chroot/nix/store/329yfilmd3nkzy3cprdzbc08ni5rc9g9-breeze-grub-6.0.4-devtools'
```
