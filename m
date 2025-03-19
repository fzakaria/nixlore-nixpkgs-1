From: "diamond-deluxe" <diamond-deluxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafc-ce: 2.8.0 -> 2.10.0
Date: Wed, 19 Mar 2025 12:22:34 +0000
Message-ID: <387096.r2698211784@nixpkgs.nixlore.dev>
In-Reply-To: <387096@nixpkgs.nixlore.dev>
References: <387096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387096#pullrequestreview-2698211784
X-GitHub-Login: diamond-deluxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds correctly. All looks good aside from the fact that the window title claims that it's YAFC CE v2.9.0, but this seems to be an upstream issue - see https://github.com/shpaass/yafc-ce/blob/2.10.0/Yafc/Yafc.csproj#L6.

Reviewed-by: diamond-deluxe <diamond-deluxe@users.noreply.github.com>
