From: "gmarler" <gmarler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prl-tools for Parallels 20 upon upgrade attempt from NixOS 24.05 to 24.11
Date: Thu, 12 Dec 2024 16:08:20 +0000
Message-ID: <364391.c2539387343@nixpkgs.nixlore.dev>
In-Reply-To: <364391@nixpkgs.nixlore.dev>
References: <364391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364391#issuecomment-2539387343
X-GitHub-Login: gmarler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get an upgrade to NixOS 24.11 with a working default prl-tools for Parallels 20 by locking the Linux kernel to the last LTS kernel (6.6) via this snippet:

```
boot.kernelPackages = pkgs.linuxPackages_6_6;
```
