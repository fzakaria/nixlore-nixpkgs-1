From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib: add option parameter for default value priority
Date: Mon, 25 Mar 2024 21:33:40 +0000
Message-ID: <296979.r1958816966@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979#pullrequestreview-1958816966
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put  my thoughts on the design in a comment.

I'll be interested to hear what @infinisil thinks about the design.

When that's agreed, we'll need:
- [x] tests in `lib/tests/modules.sh` 
- [x] documentation for the new `mkOption` arguments in the manual
- [ ] update the docs generation to show the new info
  - `nixos/lib/make-options-doc/default.nix`
  - `pkgs/tools/nix/nixos-render-docs/`
