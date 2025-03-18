From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build(deps): bump cachix/install-nix-action from 30 to 31"
Date: Tue, 18 Mar 2025 19:57:22 +0000
Message-ID: <390695.c2734556636@nixpkgs.nixlore.dev>
In-Reply-To: <390695@nixpkgs.nixlore.dev>
References: <390695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390695#issuecomment-2734556636
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to reproduce the error locally, so far.

I tried:
- Pinned nix 2.26.3 for my system.
- Ran `ci/`' `eval.compare` as in CI with the `outpaths.json` of the MR mentioned above, which was failing - no failure.
- Tried some very basic `builtins.fromJSON (builtins.readFile ./temp/outpaths.json)` and variants in `nix repl` - no failure.

Anyone else more luck?
