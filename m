From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: remove leading slash from paths
Date: Sun, 28 Jan 2024 17:22:14 +0000
Message-ID: <284508.r1847594069@nixpkgs.nixlore.dev>
In-Reply-To: <284508@nixpkgs.nixlore.dev>
References: <284508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284508#pullrequestreview-1847594069
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that cherry-picking 92b98478a830a7f7e6f65195aa1b2257798fe423 and a9161ceb5a3669ced280ce0805ad38470b5904b2 (just the composefs changes) fixes the issue as well as cherry-picking dff64f549e69a9fe83111628e0aae28654a1d6fc  (that changes the xserver module) individually.
LGTM

Reviewed-by: xaverdh <xaverdh@users.noreply.github.com>
