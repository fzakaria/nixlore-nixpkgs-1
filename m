From: "sergeykranga" <sergeykranga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Thu, 23 Nov 2023 17:37:49 +0000
Message-ID: <268986.c1824767132@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1824767132
X-GitHub-Login: sergeykranga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the versions of cloud-init used in all of these channels, it is jumping major versions. looking at the changelog, unfortunately i can't tell what can cause the issue, or whether cloud-init has anything to do with it at all:
```
# https://github.com/NixOS/nixpkgs/blob/22.11/pkgs/tools/virtualization/cloud-init/default.nix
22.11: cloud-init-22.4
# https://github.com/NixOS/nixpkgs/blob/23.05/pkgs/tools/virtualization/cloud-init/default.nix
23.05: cloud-init-23.1.2
# https://github.com/NixOS/nixpkgs/blob/24.05-pre/pkgs/tools/virtualization/cloud-init/default.nix
24.05: cloud-init-23.3.3
```

by the way thanks for checking, this has been driving me nuts and i hope i'm not crazy
