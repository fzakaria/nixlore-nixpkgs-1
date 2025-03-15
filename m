From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wireplumber: Wireplumber doesn't work correctly without `share/wireplumber` linked into `/run/current-system/sw`
Date: Sat, 15 Mar 2025 17:48:51 +0000
Message-ID: <390071.c2726849922@nixpkgs.nixlore.dev>
In-Reply-To: <390071@nixpkgs.nixlore.dev>
References: <390071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390071#issuecomment-2726849922
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I can't reproduce the issue at all. Can you post the output of `WIREPLUMBER_DEBUG=5 wireplumber` on the affected system?
