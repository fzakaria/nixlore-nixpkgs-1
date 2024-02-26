From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: fix wrapper and phases
Date: Mon, 26 Feb 2024 05:29:37 +0000
Message-ID: <291298.r1899980572@nixpkgs.nixlore.dev>
In-Reply-To: <291298@nixpkgs.nixlore.dev>
References: <291298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291298#pullrequestreview-1899980572
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, LGTM! I'm not sure when this broke, but I can confirm that the issue exists on my current NixOS unstable system and this patch resolves it. And thank you also for adding the pre/post hook calls.

Reviewed-by: evan-goode <evan-goode@users.noreply.github.com>
