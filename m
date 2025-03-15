From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wireplumber: Wireplumber doesn't work correctly without `share/wireplumber` linked into `/run/current-system/sw`
Date: Sat, 15 Mar 2025 17:42:44 +0000
Message-ID: <390071.c2726826372@nixpkgs.nixlore.dev>
In-Reply-To: <390071@nixpkgs.nixlore.dev>
References: <390071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390071#issuecomment-2726826372
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I misunderstood the problem here - the issue is that Wireplumber isn't loading some of the pre-installed Lua files from its install prefix, which is clearly a bug. I'm talking about this with upstream.
