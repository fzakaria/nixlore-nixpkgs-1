From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Mon, 03 Mar 2025 18:32:20 +0000
Message-ID: <385790.c2695230849@nixpkgs.nixlore.dev>
In-Reply-To: <385790@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#issuecomment-2695230849
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay I think I got everything sorted, I ran nixfmt and squashed that, not sure it's very readable tho.

No, and it looks nothing like what I get when I run `nixfmt` on the file, and `nixfmt-check` is also still complaining.  When I do `nix-shell --run 'nixfmt pkgs/games/openttd/default.nix'` in the nixpkgs repo base directory, I get something completely different.  How/what `nixfmt` did you use?
