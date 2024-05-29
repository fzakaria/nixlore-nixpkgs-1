From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wrapCC, wrapBintools: use absolute paths
Date: Wed, 29 May 2024 05:57:12 +0000
Message-ID: <314920.c2136574586@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920#issuecomment-2136574586
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuild from `nixpkgs-review` is going well so far, most of the failures seems to be unrelated to this change (i.e. broken packages, outdated source hashes).

https://github.com/NixOS/nixpkgs/assets/14792994/9a832b92-e9a7-462f-9d07-d910d0f0f200
```
nixpkgs-review pr \
  --no-shell \
  --eval local \
  --checkout commit \
  --extra-nixpkgs-config '{ allowUnfree = false; allowBroken = false; }' \
  --build-args '--option substitute false' \
  --print-result \
  314920
```
