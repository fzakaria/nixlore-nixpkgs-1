From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] podman: add patch for CVE-2024-1753
Date: Tue, 02 Apr 2024 10:06:17 +0000
Message-ID: <300808.r1973262853@nixpkgs.nixlore.dev>
In-Reply-To: <300808@nixpkgs.nixlore.dev>
References: <300808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300808#pullrequestreview-1973262853
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built an image with Podman with no issue.

Patch looks fine, it comes directly from the advisory.
https://github.com/containers/buildah/security/advisories/GHSA-pmf3-c36m-g5cf

Result of `nixpkgs-review pr 300808` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- out-of-tree
- podman
- podman.man

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
