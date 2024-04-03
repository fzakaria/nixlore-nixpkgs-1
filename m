From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat/add prometheus omada exporter
Date: Wed, 03 Apr 2024 20:16:06 +0000
Message-ID: <287533.c2035501464@nixpkgs.nixlore.dev>
In-Reply-To: <287533@nixpkgs.nixlore.dev>
References: <287533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287533#issuecomment-2035501464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please prefix your commits according to the contributing guidelines, i.e. instead of `feat(prometheus-omada-exporter): ...` write just `prometheus-omada-exporter: ...`. Please do the same with the other commit and also the PR title.

I think it also makes sense to reorder the two commits to have the addition of the maintainer first. Otherwise the first commit does not evaluate properly on it's own.
