From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Sun, 04 Aug 2024 16:00:52 +0000
Message-ID: <331717.r2217779574@nixpkgs.nixlore.dev>
In-Reply-To: <331717@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#pullrequestreview-2217779574
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a sanity check, found a final reference I'm afraid:

```
pkgs/os-specific/linux/zfs/2_2.nix
20:  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_8;
```
