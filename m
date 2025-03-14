From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: enable Darwin
Date: Fri, 14 Mar 2025 15:22:27 +0000
Message-ID: <389805.r2685911038@nixpkgs.nixlore.dev>
In-Reply-To: <389805@nixpkgs.nixlore.dev>
References: <389805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389805#pullrequestreview-2685911038
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very cool, thanks!

I wonder if the libtool-choice should be the default for Darwin in the implementation `buildBazelPackage` ? Might be worthwhile creating an issue, link all the bazel projects that could be fixed with this to get that discussion going.

Reviewed-by: hzeller <hzeller@users.noreply.github.com>
