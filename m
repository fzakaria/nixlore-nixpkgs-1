From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Fri, 03 Jan 2025 18:18:41 +0000
Message-ID: <369375.c2569636995@nixpkgs.nixlore.dev>
In-Reply-To: <369375@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#issuecomment-2569636995
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does build and run on `aarch64-linux` as well
```shellsession
[mateidibu@rockpro64:~]$ ras-mc-ctl --mainboard
ras-mc-ctl: mainboard: PINE64 model ROCKPro64

[mateidibu@rockpro64:~]$ ras-mc-ctl --errors
No Memory errors.

No PCIe AER errors.

No ARM processor errors.

No CXL AER uncorrectable errors.

No CXL AER correctable errors.

No CXL overflow errors.

No CXL poison errors.

No CXL generic errors.

No CXL general media errors.

No CXL DRAM errors.

No CXL memory module errors.

No Extlog errors.

No devlink errors.

No disk errors.

No Memory failure errors.

No MCE errors.


[mateidibu@rockpro64:~]$ readlink $(which ras-mc-ctl)
/nix/store/0993pmcs12fnfxalmhqsqrvrm9hbl5g9-rasdaemon-0.8.2/bin/ras-mc-ctl
```
