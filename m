From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: mark broken for Darwin
Date: Wed, 24 Jan 2024 15:44:49 +0000
Message-ID: <283524.r1841716994@nixpkgs.nixlore.dev>
In-Reply-To: <283524@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524#pullrequestreview-1841716994
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd mention: `Broken for Darwin` (But I understand there is a branching for Darwin above. And I can read that.)
Anyway, the critical information is there. The date, issue, error. I failed to mention platform.
But I can approve this as it is. I don't have darwin to test. But seems good to me.

Oh wait. Is it broken for the two darwin platforms? Or only `aarch64-darwin`? (Will check hydra.)

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
