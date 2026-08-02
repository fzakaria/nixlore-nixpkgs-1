From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: refactor, add configuration options, pkg-config output, and check phase
Date: Sun, 02 Aug 2026 07:39:20 +0000
Message-ID: <388787.c5156269281@nixpkgs.nixlore.dev>
In-Reply-To: <388787@nixpkgs.nixlore.dev>
References: <388787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388787#issuecomment-5156269281
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches fail to validate hashes now. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/548347
