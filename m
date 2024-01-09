From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase: 6.0.2 -> 6.2.4; keybase-gui: 6.0.2 -> 6.2.4; backport to 23.05
Date: Tue, 09 Jan 2024 21:23:01 +0000
Message-ID: <279435.c1883816672@nixpkgs.nixlore.dev>
In-Reply-To: <279435@nixpkgs.nixlore.dev>
References: <279435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279435#issuecomment-1883816672
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an update to the goModules hash is needed for this to build:
```
error: hash mismatch in fixed-output derivation '/nix/store/dqmlrxmh9rcp8ym4lj1m54d9ah2lv0fb-keybase-6.2.4-go-modules.drv':
         specified: sha256-D8b/pvmBGCnaRuf92FYgRcSSbN59Yu0CHKxAybdYjS4=
            got:    sha256-tXEEVEfjoKub2A4m7F3hDc5ABJ+R+axwX1+1j7e3BAM=
```
