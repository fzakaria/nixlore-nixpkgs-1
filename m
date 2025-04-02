From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 08:42:48 +0000
Message-ID: <393724.c2771839969@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2771839969
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(normally I think I'd be OK with merging as-is and following up, since it looks like this at least 'improves' reproducibility, even if it doesn't 'fix' it entirely. In this case, however, since jemalloc changes need to target staging, I think it'd be good to first try and fix the remaining problem before merging - which is why this PR is still 'draft')
