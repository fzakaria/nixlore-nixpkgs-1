From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,clippy,rustc,rustfmt: 1.80.1 -> 1.81.0
Date: Tue, 10 Sep 2024 13:14:50 +0000
Message-ID: <339854.c2340739683@nixpkgs.nixlore.dev>
In-Reply-To: <339854@nixpkgs.nixlore.dev>
References: <339854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339854#issuecomment-2340739683
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to clarify for anyone else confused about this, this fixes CVE-2024-43402, not CVE-2024-24576 (which got fixed in 1.77.2). Both are Windows-only, so the impact for Nix is zero, or at least very close to zero.
