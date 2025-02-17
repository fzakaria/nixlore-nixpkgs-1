From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-02-09
Date: Mon, 17 Feb 2025 21:16:15 +0000
Message-ID: <380680.c2664087680@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680#issuecomment-2664087680
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lesstif` fails to build on `x86_64-linux` and `aarch-linux` (see #367248): https://hydra.nixos.org/build/289829017 https://hydra.nixos.org/build/289829015 Can this be fixed?

@smaret Just to clarify, the `lesstif` build is also failing on the current HEAD of `master` (c1198e1ada08783699063bd2f982570edb6a4488). That failure seems to be unrelated to any changes in staging.
