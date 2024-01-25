From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python311Packages.msgraph-core: 0.2.2 -> 1.0.0
Date: Thu, 25 Jan 2024 08:41:39 +0000
Message-ID: <283337.r1843124536@nixpkgs.nixlore.dev>
In-Reply-To: <283337@nixpkgs.nixlore.dev>
References: <283337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283337#pullrequestreview-1843124536
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Regarding parsedmarc: The fix looks good. I'd prefer parsedmarc being built by `nixpkgs-review` to catch future regressions, but with upstream being aware, this should hopefully only be a temporary situation.

Reviewed-by: e1mo <e1mo@users.noreply.github.com>
