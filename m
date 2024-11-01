From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86BoxManagerX: init at 1.7.6.0-e
Date: Fri, 01 Nov 2024 15:49:19 +0000
Message-ID: <307611.c2452106811@nixpkgs.nixlore.dev>
In-Reply-To: <307611@nixpkgs.nixlore.dev>
References: <307611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307611#issuecomment-2452106811
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog from 4aae8545d2aa651461708e2e702ac5a9831e43f0 to faab013b3ec3e4de810995a82066afbbab91a2f6:
- Changed `pname` to be lowercase, in accordance with the nixpkgs guidelines.
- Applied suggestion to remove `with lib` usage.
- Applied suggestion to use `substituteAll` instead of `substitute` for path patch.

Changelog from faab013b3ec3e4de810995a82066afbbab91a2f6 to 51e7863ebab0893253559e55f49235cd1300565f:
- Formatted deps.nix, now that this is enforced by CI.

Changelog from 51e7863ebab0893253559e55f49235cd1300565f to dfa57fdde5deb1bc59a350d0cb3a2eda75af2179:
- Reverted suggestion to use `substituteAll`. Upon further inspection, `substituteAll` silently ignores any variables that don't start with lowercase letters. I could change the patch, but it doesn't seem worth it. I'll change the patch if anyone thinks it would be worth it, but if so please leave a suggestion for what the variable should be called.
