From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (No default controller available)
Date: Wed, 29 May 2024 11:01:58 +0000
Message-ID: <314425.c2137139453@nixpkgs.nixlore.dev>
In-Reply-To: <314425@nixpkgs.nixlore.dev>
References: <314425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314425#issuecomment-2137139453
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue can be solved by downgrading the kernal to previous version.
```nix
boot.kernelPackages = pkgs.linuxPackages_6_8;
```
 Thus closing this issue.
