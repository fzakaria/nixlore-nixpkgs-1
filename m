From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/55] garnet: used combined dotnet-sdk
Date: Thu, 11 Jul 2024 15:08:38 +0000
Message-ID: <326331.patch.9ec53df86dda@nixpkgs.nixlore.dev>
In-Reply-To: <326331@nixpkgs.nixlore.dev>
References: <326331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326331/commits/9ec53df86ddac8ea296a632780810b7ba975aa98
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the sdk dependencies to be removed from deps.nix, so the
package will build on newer sdks.
---
[nixlore: this commit changes 42168 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/9ec53df86ddac8ea296a632780810b7ba975aa98.patch
