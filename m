From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Sat, 15 Nov 2025 10:49:48 +0000
Message-ID: <372135.c3536328720@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-3536328720
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC'ing osu-lazer-bin maintainers, as osu-lazer works fine, specifically the -bin variant does not. Related to appimagetools.wrapType2. @gepbird @stepbrobd @Guanran928

The below derivation used to work: https://github.com/fufexan/nix-gaming/blob/1c993e08c87dd4cec93cd6fdb6b7131ba068bef9/pkgs/osu-lazer-bin/default.nix

Further talk about the problem here: https://github.com/fufexan/nix-gaming/issues/300
