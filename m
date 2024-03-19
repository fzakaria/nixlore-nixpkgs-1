From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: add meta.mainProgram to packages with a single binary
Date: Tue, 19 Mar 2024 02:22:59 +0000
Message-ID: <297084.patch.ff1a94e523ae@nixpkgs.nixlore.dev>
In-Reply-To: <297084@nixpkgs.nixlore.dev>
References: <297084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297084/commits/ff1a94e523ae9fb272e0581f068baee5d1068476
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-unstable channel's programs.sqlite was used to identify
packages producing exactly one binary, and these automatically added
to their package definitions wherever possible.
---
[nixlore: this commit changes 5373 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/ff1a94e523ae9fb272e0581f068baee5d1068476.patch
