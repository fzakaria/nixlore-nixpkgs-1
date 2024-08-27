From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Tue, 27 Aug 2024 15:03:30 +0000
Message-ID: <333236.c2312816697@nixpkgs.nixlore.dev>
In-Reply-To: <333236@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#issuecomment-2312816697
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 18dd486bb9b5b19379c1c4c3bf78c04c239d032e `emptyFile: use SRI hash` groke `tectonic.tests` eval. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/337728
