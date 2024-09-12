From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flitter: unstable-2020-10-05 -> 1.0.0
Date: Thu, 12 Sep 2024 13:36:08 +0000
Message-ID: <341162.c2346305984@nixpkgs.nixlore.dev>
In-Reply-To: <341162@nixpkgs.nixlore.dev>
References: <341162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341162#issuecomment-2346305984
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin ofborg fails. Interestingly, hydra does not list a single darwin build of flitter since 2022 due to it [depending python3.9 pyinput](https://hydra.nixos.org/build/178368303) which is broken on darwin.

Now that ocaml is removed it will likely try to build the darwin version again, please either fix the darwin build, remove darwin from supported platforms, or mark darwin as broken.
