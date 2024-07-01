From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sops: 3.8.1 -> 3.9.0
Date: Mon, 01 Jul 2024 21:24:39 +0000
Message-ID: <323177.r2152272873@nixpkgs.nixlore.dev>
In-Reply-To: <323177@nixpkgs.nixlore.dev>
References: <323177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323177#pullrequestreview-2152272873
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested basic functionality, diff and commits look good.

Skimmed through "What's changed" at https://github.com/getsops/sops/releases/tag/v3.9.0, nothing stood out to me apart from a CVE from a transitive dependency: https://github.com/getsops/sops/pull/1519. Do you think it warrants a backport?

Reviewed-by: h7x4 <h7x4@users.noreply.github.com>
