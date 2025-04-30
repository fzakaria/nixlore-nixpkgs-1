From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] util-linux: fix build on Darwin
Date: Wed, 30 Apr 2025 05:22:32 +0000
Message-ID: <402852.c2840839992@nixpkgs.nixlore.dev>
In-Reply-To: <402852@nixpkgs.nixlore.dev>
References: <402852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402852#issuecomment-2840839992
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave it a try and got this error in configurePhase:

```
util-linux> configure: WARNING: non-linux system; not building exch
util-linux> configure: WARNING: non-linux system; not building fincore
util-linux> configure: WARNING: non-linux system; not building fsfreeze
util-linux> configure: WARNING: non-linux system; not building blkdiscard
util-linux> configure: WARNING: non-linux system; not building blkzone
util-linux> configure: WARNING: non-linux system; not building blkpr
util-linux> configure: WARNING: non-linux system; not building ldattach
util-linux> configure: WARNING: non-linux system; not building rtcwake
util-linux> configure: WARNING: non-linux system; not building setarch
util-linux> configure: WARNING: openpty function (libutil) not found; not building script
util-linux> configure: WARNING: openpty function (libutil) not found; not building scriptlive
util-linux> configure: error: bits selected, but required cpu_set_t type not available
```
