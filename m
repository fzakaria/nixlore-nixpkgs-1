From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typos of enableParallelBuilding
Date: Thu, 12 Sep 2024 19:11:21 +0000
Message-ID: <340652.r2301184543@nixpkgs.nixlore.dev>
In-Reply-To: <340652@nixpkgs.nixlore.dev>
References: <340652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340652#pullrequestreview-2301184543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did the following:
- grepped for similar patterns, but couldn't find any other such mistakes. :heavy_check_mark: 
- built all 6 packages successfully (cherry-picked on master). :heavy_check_mark: 

It's not impossible, but very unlikely that those changes cause any reverse dependencies to fail.

LGTM.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
