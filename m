From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Thu, 19 Jun 2025 00:23:06 +0000
Message-ID: <409698.c2986116577@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-2986116577
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpcloud the failing `test_query_progress` depends on `pytest-reraise`. Did you decide to drop the latter package?
