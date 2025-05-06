From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: 13.20 -> 13.21, 14.17 -> 14.18, 15.12 -> 15.13, 16.8 -> 16.9, 17.4 -> 17.5
Date: Tue, 06 May 2025 06:46:09 +0000
Message-ID: <404572.c2853449097@nixpkgs.nixlore.dev>
In-Reply-To: <404572@nixpkgs.nixlore.dev>
References: <404572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404572#issuecomment-2853449097
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package: added 0, removed 0, changed 759, Rebuild: linux 758, darwin 635

Now, the question is whether that's good enough for master, or whether we should do #389938. This would reduce it by ~ 180 rebuilds, but I'm not sure whether it's worth the additional complexity.

Since we are effectively dealing with 5 package updates here, which could, in theory, be split across multiple PRs, I'm leaning towards this being OK. I'm not sure how much the fact that the rebuilds are independent (and thus parallelizeable) plays a role, too.
