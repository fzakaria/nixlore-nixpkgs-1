From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ci: init get-merge-commit workflow
Date: Tue, 03 Dec 2024 17:23:26 +0000
Message-ID: <361494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361494
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are preferring to use [get-merge-commit.sh](https://github.com/NixOS/nixpkgs/blob/4c9ca53890654b5e2fbb22ab8feb1842d81e01c1/ci/get-merge-commit.sh) to resolve the merge commit, let's make it a reusable workflow so we can use it in other actions (ie, in https://github.com/NixOS/nixpkgs/pull/361447)

Tested at https://github.com/JohnRTitor/nixpkgs/pull/2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/361494
base-commit: dfc9f72329696a118d656a9a3a32f64bfa2bfe10
