From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocmPackages: disable the @r-ryantm bot for ROCm
Date: Wed, 26 Feb 2025 16:37:57 +0000
Message-ID: <385294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385294
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the PRs by the @r-ryantm bot, like https://github.com/NixOS/nixpkgs/pull/305281, useful to anybody who is working on ROCm?

I am mostly ignoring them, because I feel like it would not make sense to rely on them as a basis for updating ROCm, and I have also not found them useful as a way to notify me about new versions of packages.

In my opinion it would be best to opt out of using them, to get rid of the clutter they create.
The update script that the bot is one user of, on the other hand, I have found useful, and would like to keep.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385294
