From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Sat, 06 Sep 2025 06:59:07 +0000
Message-ID: <414394.c3261430376@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3261430376
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux
> ❌ 1 package failed to build:

Failed due to github aarch64 runners not having proper features.

Passes in nix community aarch64 builder.

```
[johnrtitor@build05:~]$ nix build github:nixos/nixpkgs/refs/pull/414394/merge#nixosTests.refind --impure --print-out-paths
/nix/store/a9p3g5nzk53c29ag2iy39nzjcrbfzg6s-vm-test-run-refind
```
