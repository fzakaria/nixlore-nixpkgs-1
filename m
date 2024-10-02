From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrunfw: 4.3.0 -> 4.4.1, libkrun: 1.9.4 -> 1.9.5
Date: Wed, 02 Oct 2024 05:58:17 +0000
Message-ID: <345818.c2387686651@nixpkgs.nixlore.dev>
In-Reply-To: <345818@nixpkgs.nixlore.dev>
References: <345818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345818#issuecomment-2387686651
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sev fails due to:
```
cp config-libkrunfw-sev_aarch64 linux-6.6.52/.config
cp: cannot stat 'config-libkrunfw-sev_aarch64': No such file or directory
make: *** [Makefile:77: linux-6.6.52] Error 1
```
