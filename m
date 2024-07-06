From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable fbdev when available
Date: Sat, 06 Jul 2024 08:00:18 +0000
Message-ID: <324921.c2211699218@nixpkgs.nixlore.dev>
In-Reply-To: <324921@nixpkgs.nixlore.dev>
References: <324921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324921#issuecomment-2211699218
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not feasible (or a good idea) for us to try to maintain kernel patches that will never make it upstream.  If this command line change works, that's probably the way to go.
