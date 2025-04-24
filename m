From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Thu, 24 Apr 2025 06:54:57 +0000
Message-ID: <401335.r2789928294@nixpkgs.nixlore.dev>
In-Reply-To: <401335@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#pullrequestreview-2789928294
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in the end: why making this a systemd script instead of kernel parameters (to start on boot) + activation scripts (to start and stop on rebuild)?
