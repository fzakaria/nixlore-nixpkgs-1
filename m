From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Wed, 19 Feb 2025 19:16:19 +0000
Message-ID: <380842.c2669543778@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#issuecomment-2669543778
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review failed on `x86_64-linux` and `aarch64-linux` due to consuming too many resources but I was able to get the results on Darwin:

### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- crystal_1_2
- crystal_1_7
- crystal_1_8
- crystal_1_9
- scry
- shards_0_17

  :white_check_mark: 27 packages built:

- ameba
- amqpcat
- blahaj
- crystal (crystal_1_15)
- crystal.bin (crystal_1_15.bin)
- crystal.lib (crystal_1_15.lib)
- crystal2nix
- crystal_1_11
- crystal_1_11.bin
- crystal_1_11.lib
- crystal_1_12
- crystal_1_12.bin
- crystal_1_12.lib
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- crystal_1_2
- crystal_1_7
- crystal_1_8
- crystal_1_9
- scry
- shards_0_17

  :x: 27 packages failed to build:

- ameba
- amqpcat
- blahaj
- crystal (crystal_1_15)
- crystal.bin (crystal_1_15.bin)
- crystal.lib (crystal_1_15.lib)
- crystal2nix
- crystal_1_11
- crystal_1_11.bin
- crystal_1_11.lib
- crystal_1_12
- crystal_1_12.bin
- crystal_1_12.lib
- crystal_1_14
- crystal_1_14.bin
- crystal_1_14.lib
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

Logs: https://github.com/donovanglover/nixpkgs-review-gha/actions/runs/13418227799/job/37484304137#step:6:3998
