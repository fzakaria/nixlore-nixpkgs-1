From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Wed, 17 Jan 2024 15:20:41 +0000
Message-ID: <271493.r1827547121@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#pullrequestreview-1827547121
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds as expected and the package seems to work nicely on my end.

![image](https://github.com/NixOS/nixpkgs/assets/5727578/633a642d-5df6-427f-b8ae-70314eb53547)

No hash mismatch at all (tried both x86-64-linux and aarch64-linux):
```
$ nix build github:nixos/nixpkgs/pull/271493/head#en-croissant.pnpm-deps --print-out-paths 
/nix/store/59nsarxf4sly419as0b9sgd0fn2cvv8q-en-croissant-pnpm-deps-0.8.0

$ nix build github:nixos/nixpkgs/pull/271493/head#legacyPackages.aarch64-linux.en-croissant.pnpm-deps --print-out-paths
/nix/store/59nsarxf4sly419as0b9sgd0fn2cvv8q-en-croissant-pnpm-deps-0.8.0
