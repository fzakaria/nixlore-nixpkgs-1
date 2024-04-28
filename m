From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonCatchConflictsHook: prevent exponential worst-case
Date: Sun, 28 Apr 2024 06:46:06 +0000
Message-ID: <305619.r2026918434@nixpkgs.nixlore.dev>
In-Reply-To: <305619@nixpkgs.nixlore.dev>
References: <305619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305619#pullrequestreview-2026918434
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
Thanks for the fix. It looks good to be merged.

I think it would be better if it would display the first 5 paths leading to a collision instead of just one. I guess this would still be in linear time and it would allow to better grasp the complexity of the underlying dependency conflict and make it easier to debug it.
But I don't want to block this. This could be done in a separate PR

Reviewed-by: DavHau <DavHau@users.noreply.github.com>
