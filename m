From: "BOHverkill" <bohverkill@bohverkill.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: fix package extension links
Date: Wed, 07 Feb 2024 19:43:06 +0000
Message-ID: <287054.patch.7134b5842175@nixpkgs.nixlore.dev>
In-Reply-To: <287054@nixpkgs.nixlore.dev>
References: <287054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287054/commits/7134b584217549a15ffb67317a8201e6e706476c
X-GitHub-Login: BOHverkill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package extension links point to a blank page, because the package
query is set as a path instead of a query parameter.
---
 .../doc/manual/configuration/customizing-packages.section.md  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index 074932b3f110..db7a6c60fade 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -33,8 +33,8 @@ Unfortunately, Nixpkgs currently lacks a way to query available package configur
 ::: {.note}
 For example, many packages come with extensions one might add.
 Examples include:
-- [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)
-- [`python310Packages.requests`](https://search.nixos.org/packages/query=python310Packages.requests)
+- [`passExtensions.pass-otp`](https://search.nixos.org/packages?query=passExtensions.pass-otp)
+- [`python312Packages.requests`](https://search.nixos.org/packages?query=python312Packages.requests)
 
 You can use them like this:
 ```nix
