From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1710 -> 1742
Date: Wed, 03 Jan 2024 18:35:07 +0000
Message-ID: <278120.r1802882543@nixpkgs.nixlore.dev>
In-Reply-To: <278120@nixpkgs.nixlore.dev>
References: <278120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278120#pullrequestreview-1802882543
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds & runs on `x86_64-linux`.

Also builds with `cudaSupport = true;` and `rocmSupport = true;` (after rebasing for the fixes from #277709).

Reviewed-by: newAM <newAM@users.noreply.github.com>
