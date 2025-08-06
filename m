From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-ui: 0.54.0 -> 0.54.2
Date: Wed, 06 Aug 2025 07:49:00 +0000
Message-ID: <422784.c3157880084@nixpkgs.nixlore.dev>
In-Reply-To: <422784@nixpkgs.nixlore.dev>
References: <422784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422784#issuecomment-3157880084
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NetBird client will require module adjustments after introduction of profiles in 0.52.0+

We have fixed this with `0.53.0`: we're handling `--config`/`$NB_CONFIG` as the location of the default profile instead of ignoring it. It should be fully backwards compatible, unless user installed `0.52.x` in the meantime.
