From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roblox-studio: init at 0.681.0.6810806
Date: Sat, 06 Jun 2026 16:07:55 +0000
Message-ID: <424118.c4639607514@nixpkgs.nixlore.dev>
In-Reply-To: <424118@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118#issuecomment-4639607514
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any explanation as to why the hash has not needed to be recomputed in this case? Please excuse my skepticism, but I haven't seen any evidence of the problem you describe and it would be unnecessary to solve a problem that doesn't exist.

So when I pushed to my pr https://github.com/NixOS/nixpkgs/pull/491420 after not even a week, I had to recompute new hashes, because the program changed even if it was the same version. See https://github.com/NixOS/nixpkgs/commit/1e78819174a0aac529baa1f50a01f255ca03056f for an example of this problem.
