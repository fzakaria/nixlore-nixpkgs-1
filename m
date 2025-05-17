From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Sat, 17 May 2025 12:42:36 +0000
Message-ID: <407728.c2888366807@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2888366807
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit, thanks for the regex change, I did a manual `nix-update` because indeed the regex didn't work but I forgot to then also go back to update the regex... could you run `nixpkgs-review` again? I tried to do so but I indeed do not have 128 GB of RAM... I had two machines, one at 8 cores with 16GB and one at 12 cores with 16GB, but those got stuck on 31 builds remaining for over an hour... I simply don't have the power :cry: ...

Also, regarding those version numbers, `fstar` builds two (!) different pinned versions of Z3, so if different versions are needed, they could easily get `overrideAttrs`'d: https://github.com/NixOS/nixpkgs/blob/443816924f0af0bd8b22498bc35769ebe64e3485/pkgs/by-name/fs/fstar/z3/default.nix#L15-L41

That makes me think a `nixpkgs-review` suffices to make sure that we don't break anything...
