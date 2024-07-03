From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix for overrides not in a registry
Date: Wed, 03 Jul 2024 00:55:21 +0000
Message-ID: <324004.c2204803142@nixpkgs.nixlore.dev>
In-Reply-To: <324004@nixpkgs.nixlore.dev>
References: <324004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324004#issuecomment-2204803142
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, something's going on with `DelaunayTriangulation.jl`. I typically run tests against the top 1000 most popular Julia packages, but we don't have complete coverage of all packages.

This appears unrelated to the `packageOverrides` issue, could you file a separate issue?
