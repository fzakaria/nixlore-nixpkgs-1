From: "lucat1" <lucat1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make the autobpm plugin depend on librosa
Date: Sun, 15 Sep 2024 19:33:26 +0000
Message-ID: <340185.c2351762906@nixpkgs.nixlore.dev>
In-Reply-To: <340185@nixpkgs.nixlore.dev>
References: <340185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340185#issuecomment-2351762906
X-GitHub-Login: lucat1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it does something different to add resampy via a nix-shell hook like that, v.s adding it alongisde librosa, as the later adds all the propagated dependencies of resampy as well.

Oh I didn't know that. Thank you!

I did try it and it works. Thanks!
