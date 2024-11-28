From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_electricsheep:_add_patch_for_Boost_=E2=89=A5_1.?= =?utf-8?q?85?=
Date: Thu, 28 Nov 2024 07:42:26 +0000
Message-ID: <359748.rc1861652859@nixpkgs.nixlore.dev>
In-Reply-To: <359748.rc1861640983@nixpkgs.nixlore.dev>
References: <359748@nixpkgs.nixlore.dev> <359748.rc1861640983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359748#discussion_r1861652859
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electricsheep/boost-1.85.patch b/pkgs/by-name/el/electricsheep/boost-1.85.patch

This has come up a few times before; they sadly do if you ever force‐push, and fairly aggressively too; I’ve seen GC’d commits from this year, you can type random PR numbers in Nixpkgs and find force‐pushed commits that have disappeared. So if the PR needs amending for review feedback, it could break past revisions of Nixpkgs. That’s a general FOD problem, but best to avoid making it worse than we have to.
