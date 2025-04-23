From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2 (fixed nix build)
Date: Wed, 23 Apr 2025 15:34:09 +0000
Message-ID: <401156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401156
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates `libblake3` to version `1.8.2`.

This is the second attempt and fixes #401117.

The change that needed to be made was adding `tbb` to the `propagatedBuildInputs`.

@spiage @floki @imincik Can you please verify this is working? I did test the previous PR locally but somehow my configuration didn't reveal the issue, although I was eventually able to reproduce and hopefully fix.

Related:

- #400426 

## Things done

- Built on platform(s)
  - [ ] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401156
base-commit: 9c3177de071343a4d2e9ae71828fde9010de7838
