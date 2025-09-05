From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 05 Sep 2025 16:19:38 +0000
Message-ID: <414394.r3189992811@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#pullrequestreview-3189992811
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would note that nixos VM testing passes.

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/414394/merge#nixosTests.refind --impure --print-out-paths
/nix/store/c9jdaw3kql004rnbc9jsfnzxii4vgbhh-vm-test-run-refind
```
