From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.5.6 -> 1.5.7
Date: Thu, 20 Feb 2025 11:19:11 +0000
Message-ID: <383579.c2671203446@nixpkgs.nixlore.dev>
In-Reply-To: <383579@nixpkgs.nixlore.dev>
References: <383579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383579#issuecomment-2671203446
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the release notes:
> man pages were not properly updated in this package, and are still pointing to v1.5.6 [...]

We should either apply [this patch](https://github.com/facebook/zstd/commit/6af3842118ea5325480b403213b2a9fbed3d3d74) or build the man pages ourselves.
