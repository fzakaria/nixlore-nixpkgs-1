From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: Darwin cross-compiler build fixes
Date: Sun, 03 Dec 2023 07:18:19 +0000
Message-ID: <271787.r1761147381@nixpkgs.nixlore.dev>
In-Reply-To: <271787@nixpkgs.nixlore.dev>
References: <271787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271787#pullrequestreview-1761147381
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks so much for this! lgtm. this will get `qmk` building on `x86_64-darwin` again which is good enough for me. qmk on `aarch64-darwin` has [pretty much never worked](https://hydra.nixos.org/job/nixpkgs/trunk/qmk.aarch64-darwin) and i can look into that later.

Reviewed-by: emilytrau <emilytrau@users.noreply.github.com>
