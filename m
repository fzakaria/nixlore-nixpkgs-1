From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Fri, 18 Apr 2025 15:03:27 +0000
Message-ID: <398828.c2815607143@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2815607143
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problems with setting locations was fixed by disabling location compression.

Thanks for the pointer, so I guess the actual cause is we do not build libxml2 with legacy support: https://github.com/GNOME/libxml2/commit/f7f14537727bf6845d0eea08cd1fdc30accc2a53.

Can we probably target this PR to master? (I want the second commit land faster)
