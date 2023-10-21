From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/statsd: convert to `DynamicUser`
Date: Sat, 21 Oct 2023 01:12:02 +0000
Message-ID: <262426.c1773580553@nixpkgs.nixlore.dev>
In-Reply-To: <262426@nixpkgs.nixlore.dev>
References: <262426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262426#issuecomment-1773580553
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I really think this should have a nixos test to ensure such a problem won't happen again, I'm inclined to merge it before that happens. This issue seems to break the entire module.

One workaround would be to set `ids.uids.statsd` manually.
