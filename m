From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 16:18:00 +0000
Message-ID: <286172.r1863199093@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#pullrequestreview-1863199093
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a few documentation changes. Otherwise LGTM, I'm running this on my server now and it seems to work!

I'm still not entirely happy to see `mode: 432` in my homeserver.yaml without any comment as to what this value means but I guess this isn't something we can really fix in any good way, so I guess we can keep it like that.
