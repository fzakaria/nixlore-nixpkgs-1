From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wezterm rendering is broken in master
Date: Thu, 22 Aug 2024 02:38:34 +0000
Message-ID: <336069.c2303564435@nixpkgs.nixlore.dev>
In-Reply-To: <336069@nixpkgs.nixlore.dev>
References: <336069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336069#issuecomment-2303564435
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I posted a temporary workaround using WezTerm as Flake in [WezTerm Issue #5990](https://github.com/wez/wezterm/issues/5990#issuecomment-2303556897). Then it doesn't matter if `front_end` is not set, `OpenGL` or has been switched to `WebGpu`.

Credits go to [davidsierradz](https://github.com/wez/wezterm/issues/5990#issuecomment-2297743381) for figuring this out. I just described it in a little more detail.
