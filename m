From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Utility suggestion: fetchPatchFromGitHub
Date: Wed, 27 Mar 2024 11:54:42 +0000
Message-ID: <299393.c2022588313@nixpkgs.nixlore.dev>
In-Reply-To: <299393@nixpkgs.nixlore.dev>
References: <299393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299393#issuecomment-2022588313
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your single example triggered the sliding bar from GitHub web interface.
In terms of look and feel, it is very better.
Also it adds only three parameters while removing one - and those parameters are already present on `fetchFromGitHub`, so everyone knows them.

Also we have `fetchDebianPatch`,  a rarely used function - 37 hits, some of them being re-implementations.
If fetchPatchFromGitHub looks bad, then `fetchDebianPatch` looks equally bad.
