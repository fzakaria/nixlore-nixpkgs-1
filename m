From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_electricsheep:_add_patch_for_Boost_=E2=89=A5_1.?= =?utf-8?q?85?=
Date: Thu, 28 Nov 2024 07:32:56 +0000
Message-ID: <359748.rc1861640983@nixpkgs.nixlore.dev>
In-Reply-To: <359748.patch.8fa5e5b33f9d@nixpkgs.nixlore.dev>
References: <359748@nixpkgs.nixlore.dev> <359748.patch.8fa5e5b33f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359748#discussion_r1861640983
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/electricsheep/boost-1.85.patch b/pkgs/by-name/el/electricsheep/boost-1.85.patch

You could avoid carrying a copy of the patch if you don't delete your upstream branch and use `https://github.com/scottdraves/electricsheep/commit/a8a7f4460b8f46ca752389f3e1fa43b5c95f2bac.patch` as the url. Besides, I don't think Github ever garbage collects these URLs, but I couldn't find any docs about that.
