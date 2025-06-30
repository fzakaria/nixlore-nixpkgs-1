From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Mon, 30 Jun 2025 13:16:18 +0000
Message-ID: <409698.c3019119135@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-3019119135
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be related to int128 support on aarch64-linux, as using int64 returns the expected empty result set.
