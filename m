From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: migrate to prefetch-yarn-deps
Date: Thu, 23 Nov 2023 05:23:08 +0000
Message-ID: <269300.r1745720602@nixpkgs.nixlore.dev>
In-Reply-To: <269300@nixpkgs.nixlore.dev>
References: <269300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269300#pullrequestreview-1745720602
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks OK to me.  I can't test this, because nix on my system wants to build Electron for some reason, so I'm going to trust that `prefetch-yarn-deps` has been tested sufficiently that if `heroic` still builds, then it's safe to merge.

Reviewed-by: aidalgol <aidalgol@users.noreply.github.com>
