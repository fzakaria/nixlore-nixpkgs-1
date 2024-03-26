From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.huggingface-hub: 0.22.0 -> 0.22.2, python311Packages.transformers: 4.39.1 -> 4.39.2
Date: Tue, 26 Mar 2024 21:29:22 +0000
Message-ID: <299198.c2021507058@nixpkgs.nixlore.dev>
In-Reply-To: <299198@nixpkgs.nixlore.dev>
References: <299198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299198#issuecomment-2021507058
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 52 packages failed to build:
```
$ hydra-check --short --channel master  $(sed '/\.dist$/d' failed-list)
[...]
Build Status for python311Packages.k-diffusion.x86_64-linux on master
✔ python3.11-k-diffusion-0.1.1.post1 from 2024-03-26 - https://hydra.nixos.org/build/254309613
```
shows one package in the failing list that succeeds on master without this change.
