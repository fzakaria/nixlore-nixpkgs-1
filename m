From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] cups: apply patches for CVE-2024-47175
Date: Mon, 30 Sep 2024 11:47:04 +0000
Message-ID: <345101.r2337271857@nixpkgs.nixlore.dev>
In-Reply-To: <345101@nixpkgs.nixlore.dev>
References: <345101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345101#pullrequestreview-2337271857
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failed CI check is a patch difference warning. The difference is caused by 24.05 cups already carrying patches and thus doesn't need to reintroduce `fetchpatch` and `patches = [];`, so the warning could be safely dismissed.

Reviewed-by: nbdd0121 <nbdd0121@users.noreply.github.com>
