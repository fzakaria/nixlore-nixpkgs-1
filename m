From: "Cat" <denperidge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upgrading.chapter.md - Added NixOS-Nix version table
Date: Fri, 26 Jul 2024 23:39:45 +0000
Message-ID: <330293.patch.9af32ae5d514@nixpkgs.nixlore.dev>
In-Reply-To: <330293@nixpkgs.nixlore.dev>
References: <330293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330293/commits/9af32ae5d5142adcfd861f4ea52694eb616981f3
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/installation/upgrading.chapter.md  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index 1a3fc10ec800..713a9013bde5 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -95,6 +95,30 @@ easily, so in that case you will not be able to go back to your original
 channel.
 :::
 
+|  NixOS version  |  Nix version  |
+| --------------- | ------------- |
+|      24.05      |    2.18       |
+|      23.11      |    2.18       |
+|      23.05      |    2.13       |
+|      22.11      |    2.11       |
+|      22.05      |    2.8        |
+|      21.11      |    2.3        |
+|      21.05      |    2.3        |
+|      20.09      |    2.3.11     |
+|      20.03      |    2.3.6      |
+|      19.09      |    2.3.3      |
+|      19.03      |    2.2.2      |
+|      18.09      |    2.1.3      |
+|      18.03      |    2.0.4      |
+|      17.09      |    1.11.16    |
+|      17.03      |    1.11.14    |
+|      16.09      |    1.11.8     |
+|      16.03      |    1.11.4     |
+|      15.09      |    1.10       |
+|      14.12      |    1.8        |
+|      14.04      |    1.7        |
+|      13.10      |    1.6.1      |
+
 ## Automatic Upgrades {#sec-upgrading-automatic}
 
 You can keep a NixOS system up-to-date automatically by adding the
