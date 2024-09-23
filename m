From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Mon, 23 Sep 2024 20:41:49 +0000
Message-ID: <343806.c2369341647@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2369341647
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I did try and override `wlroots` and pass that modified derivation to `dwl`. I'm still working it out, but it seems by overriding the Mesa input of `wlroots`, it then can't find things like `libdrm` or `cmake`.

We should likely document this behaviour with Mesa, though.
