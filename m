From: "Cabia Rangris" <me+gh@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add a reference to review threads in PR template
Date: Wed, 20 Nov 2024 10:51:58 +0000
Message-ID: <357528.patch.571ffbb3f47c@nixpkgs.nixlore.dev>
In-Reply-To: <357528@nixpkgs.nixlore.dev>
References: <357528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357528/commits/571ffbb3f47c06c789931c4fa7be4367d5569564
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 16481ee4c513..bf1992e16535 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -46,5 +46,8 @@ Reviewing guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.m
 
 Add a :+1: [reaction] to [pull requests you find important].
 
+Drop a message in [this thread](https://discourse.nixos.org/t/prs-ready-for-review/) to ask for a review, or in [this one](https://discourse.nixos.org/t/prs-already-reviewed/) if you think this PR is ready to be merged!
+
 [reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
 [pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
+
