From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki: 3.2.1 -> 3.3.1
Date: Wed, 18 Dec 2024 12:37:55 +0000
Message-ID: <360603.r2511712822@nixpkgs.nixlore.dev>
In-Reply-To: <360603@nixpkgs.nixlore.dev>
References: <360603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360603#pullrequestreview-2511712822
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thought for a moment that doing this via `patches`, i.e. referencing https://github.com/grafana/loki/pull/15059.patch, would be better but forgot/overlooked the fact that we're referencing `src` directly in the test. So this seems good enough to get the test fixed until the next release :+1:

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
