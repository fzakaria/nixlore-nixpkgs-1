From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add wlr portal back with mkDefault
Date: Tue, 29 Oct 2024 23:25:29 +0000
Message-ID: <352193.r2403265676@nixpkgs.nixlore.dev>
In-Reply-To: <352193@nixpkgs.nixlore.dev>
References: <352193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352193#pullrequestreview-2403265676
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested #348792 with the wlr and gtk portals in `default` but unfortunately just noticed now that the PR removed that since my local configuration was overriding it. I also think that we don't need `mkDefault` here, though.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
