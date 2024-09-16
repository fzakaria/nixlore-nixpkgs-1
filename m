From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rename `openzfs_unstable` to `openzfs_staging`
Date: Mon, 16 Sep 2024 16:10:06 +0000
Message-ID: <342339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342339
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the naming of `openzfs_unstable` doesn't actually reflect any upstream convention. Besides, it's updated to reflect the latest staging branch version in openzfs, making naming that reflects this much clearer.

Personally, when I started using `openzfs_unstable`, I found the naming confusing, and finding adequate documentation to explain it's functioning was hard. I think by naming the package after what it targets upstream, we make it much easier for users to understand the intention of the package.

See additional discussion here: #341596

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342339
