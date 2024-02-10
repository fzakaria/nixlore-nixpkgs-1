From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optax: don't propagate jaxlib to avoid collisions
Date: Sat, 10 Feb 2024 15:02:17 +0000
Message-ID: <287793.c1937029221@nixpkgs.nixlore.dev>
In-Reply-To: <287793@nixpkgs.nixlore.dev>
References: <287793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287793#issuecomment-1937029221
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is surprising if the change works, given that `strictDeps` is set to true for Python packages. My guess is that `jaxlib` can be entirely removed from the expression...
