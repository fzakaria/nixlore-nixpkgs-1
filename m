From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rm empty inherit
Date: Fri, 23 May 2025 02:44:17 +0000
Message-ID: <408584.c2903094381@nixpkgs.nixlore.dev>
In-Reply-To: <408584@nixpkgs.nixlore.dev>
References: <408584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408584#issuecomment-2903094381
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work!

> It will trigger a warning in nixd

Now that we have nixf-diagnose packaged in Nixpkgs (#406649), hopefully this can be enforced by our CI (related #332695) soon.
