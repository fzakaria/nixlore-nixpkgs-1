From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: 0.2.1 -> 0.3.0
Date: Wed, 05 Jun 2024 15:40:56 +0000
Message-ID: <317447.r2099583134@nixpkgs.nixlore.dev>
In-Reply-To: <317447@nixpkgs.nixlore.dev>
References: <317447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317447#pullrequestreview-2099583134
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for keeping up with the updates.

I believe we'll need to change the build phase for `hyprcursor` support. From a quick look, it should be a simple change to `just all_with_hyprcursor` if I'm not mistaken.

Upstream's v0.3.0 release assets seem to include `hyprcursor` support by default, so I think it's fine if we do so as well.
