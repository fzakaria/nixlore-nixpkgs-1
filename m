From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Fri, 18 Apr 2025 23:04:05 +0000
Message-ID: <388855.c2816327760@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#issuecomment-2816327760
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fyi it seems that `nix-update-script` doesn't do the right thing for `eztrace`. For me it downgrades from `2.1.1` -> `2.1`. I'm not very familiar with how it works under the hood and I'm not sure how to fix that. Since you enabled that in #395939 maybe you have some ideas?

It's because nix-update uses the latest release if one is found https://github.com/Mic92/nix-update/blob/d3a58c41034c788e7917ea09fe051acbe56dc5c4/nix_update/version/gitlab.py#L40. Someone should probably submit a feature request for always using the latest tag.
