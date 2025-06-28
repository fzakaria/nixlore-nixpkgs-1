From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python314: address CVE-2025-4517, CVE-2025-4330, CVE-2025-4138, CVE-2024-12718, CVE-2025-4435
Date: Sat, 28 Jun 2025 09:47:10 +0000
Message-ID: <415331.c3015148833@nixpkgs.nixlore.dev>
In-Reply-To: <415331@nixpkgs.nixlore.dev>
References: <415331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415331#issuecomment-3015148833
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs backports of some of:
- #381614
- #390161
- #397356
- #405284
- #411319
- #417666

Since none of those happened, I assume it just doesn't make sense to try to backport these patches either.
