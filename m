From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/no-channel: fix typo
Date: Wed, 07 May 2025 18:09:30 +0000
Message-ID: <405001.patch.02f2714c55d4@nixpkgs.nixlore.dev>
In-Reply-To: <405001@nixpkgs.nixlore.dev>
References: <405001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405001/commits/02f2714c55d44b9fb949386811b123407f9da963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/no-channel.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/no-channel.yml b/.github/workflows/no-channel.yml
index 8a0d78114613..ce0d50fed15d 100644
--- a/.github/workflows/no-channel.yml
+++ b/.github/workflows/no-channel.yml
@@ -12,7 +12,7 @@ jobs:
     if: |
       startsWith(github.event.pull_request.base.ref, 'nixos-') ||
       startsWith(github.event.pull_request.base.ref, 'nixpkgs-')
-    name: "This PR is is targeting a channel branch"
+    name: "This PR is targeting a channel branch"
     runs-on: ubuntu-24.04
     steps:
       - run: |
