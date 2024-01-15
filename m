From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: fix oom-score-adj test due to no permission
Date: Mon, 15 Jan 2024 18:21:47 +0000
Message-ID: <281035.r1822124714@nixpkgs.nixlore.dev>
In-Reply-To: <281035@nixpkgs.nixlore.dev>
References: <281035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281035#pullrequestreview-1822124714
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built `redis` and `pkgsStatic.redis` on x86_64 Linux with the patch rebased on master, everything looks good. The patch only touches tests so it should be fine.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
