From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Fri, 20 Jun 2025 19:02:39 +0000
Message-ID: <415265.c2992559134@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2992559134
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: @emilazy pointed me towards `__darwinAllowLocalNetworking`, which should fix the networking issue.

I will have another go at it once I have an appropriate build-setup, in the meantime I will keep the checks disabled on darwin.
I consider this PR ready to merge. How about you @RossSmyth ?
