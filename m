From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Fri, 18 Apr 2025 21:33:11 +0000
Message-ID: <388855.c2816226791@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#issuecomment-2816226791
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@awwpotato, fyi it seems that `nix-update-script` doesn't do the right thing for `eztrace`. For me it downgrades from `2.1.1` -> `2.1`. I'm not very familiar with how it works under the hood and I'm not sure how to fix that. Since you enabled that in #395939 maybe you have some ideas?
