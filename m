From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtoxcore: 0.2.18 -> 0.2.19
Date: Mon, 01 Apr 2024 16:41:48 +0000
Message-ID: <299633.r1971683937@nixpkgs.nixlore.dev>
In-Reply-To: <299633@nixpkgs.nixlore.dev>
References: <299633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299633#pullrequestreview-1971683937
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why has `meta.platforms` been removed? There is now the label `8.has: clean-up`, Hydra won't build this on aarch64-linux.
