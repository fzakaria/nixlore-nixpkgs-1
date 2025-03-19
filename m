From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.6 -> 1.4.0
Date: Wed, 19 Mar 2025 17:25:21 +0000
Message-ID: <391099.r2699444845@nixpkgs.nixlore.dev>
In-Reply-To: <391099@nixpkgs.nixlore.dev>
References: <391099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391099#pullrequestreview-2699444845
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM considering existing functions still work.

Should we add something to the existing expression (in this PR or future ones) to support new features?

```console
$ nix run github:NixOS/nixpkgs/refs/pull/391099/head#apptainer -- exec "$(nix build --no-link --print-out-paths -L github:NixOS/nixpkgs/refs/pull/391099/head#apptainer.tests.image-hello-cowsay)" hello
INFO:    gocryptfs not found, will not be able to use gocryptfs
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
