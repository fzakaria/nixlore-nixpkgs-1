From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Sun, 19 Jan 2025 19:42:33 +0000
Message-ID: <369956.r2561076966@nixpkgs.nixlore.dev>
In-Reply-To: <369956@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#pullrequestreview-2561076966
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am still not convinced that using the `effectiveStdenv` trick is a good solution. It is rather messy, since we need to put that in every package that has a CUDA option. I think this should be solved somewhere at the top level, so that not every package has to handle the issue.
However, for now let's fix the problem.

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
