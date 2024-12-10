From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] linuxPackages.openafs: Patch for Linux kernel 6.12
Date: Tue, 10 Dec 2024 21:09:06 +0000
Message-ID: <361600.c2532896505@nixpkgs.nixlore.dev>
In-Reply-To: <361600@nixpkgs.nixlore.dev>
References: <361600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361600#issuecomment-2532896505
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure I get is this:

```
       > Running phase: buildPhase
       > /nix/store/2xw5iqy16khc2fp0h9mn2q1nnqhx0x9b-stdenv-linux/setup: line 1586: /nix/store/pxic1zyba59whccpw2x87vca6xhz2bpa-branches-r19663/6.12/deblob-6.12: No such file or directory
       For full logs, run 'nix log /nix/store/jp5acbbwky0sh338fdljqp3ygignsb18-linux-6.12.4-libre-src.drv'.
```

Is this expected?
