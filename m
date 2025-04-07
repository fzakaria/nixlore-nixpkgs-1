From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] treewide: adopt android packages as NixOS/android
Date: Mon, 07 Apr 2025 17:40:37 +0000
Message-ID: <396869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396869
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a cosmetic change, this brings android studio and other packages under the wing of @NixOS/android .

It makes sense that we take ownership of all "official" android things on Nixpkgs. This ensures we get bug reports, and they remain up to date.

Not sure if I should have included `git-repo`, thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/396869
base-commit: 0d5dc32b97c4530d45bca3e51c612cecb1ec828b
