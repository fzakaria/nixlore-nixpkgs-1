From: "angela-dang-src" <angela-dang-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix for overrides not in a registry
Date: Fri, 05 Jul 2024 01:24:22 +0000
Message-ID: <324004.c2209841109@nixpkgs.nixlore.dev>
In-Reply-To: <324004@nixpkgs.nixlore.dev>
References: <324004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324004#issuecomment-2209841109
X-GitHub-Login: angela-dang-src
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, something's going on with `DelaunayTriangulation.jl`. I typically run tests against the top 1000 most popular Julia packages, but we don't have complete coverage of all packages.
> 
> This appears unrelated to the `packageOverrides` issue, could you file a separate issue?

@fedeinthemix already did that in #324654, as noted in the cross-mention.

#324654 is interesting because the issue seems to be happening with fairly popular packages, not just StanSample.
