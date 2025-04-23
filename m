From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 13:31:51 +0000
Message-ID: <399404.c2824321327@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2824321327
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [grafana: 11.6.0 -> 11.6.0+security-01](https://github.com/NixOS/nixpkgs/pull/399404/commits/60d24ed4185a29f6c80668641a6b5e974a427a0b) has been added to this PR and should be removed

Yeah, I wanted to pick a parent commit that's before the libblake breakage. With that being reverted in master now I'll rebase in a bit, addressing the comments at the same time.
