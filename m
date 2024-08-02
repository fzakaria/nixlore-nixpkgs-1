From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Fri, 02 Aug 2024 08:08:30 +0000
Message-ID: <313497.c2264816768@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2264816768
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do you one worse, I believe there is behaviour inconsistency that 9999years found while fiddling with CppNix 2.20 a while ago (which may well exist in lix also) where `git+file://something` behaves differently than `git+file:something`.

The exact details elude me since it was several months ago, but it's truly Nix levels of broken.

Edit: ahh here we go, we do have a bug report. (edit 2 with the correct URL oops) https://git.lix.systems/lix-project/lix/issues/200
