From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update RoCM substitutions for tinygrad
Date: Mon, 23 Dec 2024 08:43:03 +0000
Message-ID: <367501.c2559216549@nixpkgs.nixlore.dev>
In-Reply-To: <367501@nixpkgs.nixlore.dev>
References: <367501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367501#issuecomment-2559216549
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be a patch needed for the `/opt/rocm` here: https://github.com/tinygrad/tinygrad/blob/a556adf0280c66e9baceb43cf280e3bfad30056e/tinygrad/runtime/support/compiler_hip.py#L43

At least I have this patched in [tinygrad-nix](https://github.com/wozeparrot/tinygrad-nix/blob/main/tinygrad.nix#L71).

But otherwise, LGTM.
