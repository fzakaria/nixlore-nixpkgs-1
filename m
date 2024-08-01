From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2p26 -> 5.2p32; add upstream fix for `pop_var_context` error
Date: Thu, 01 Aug 2024 14:39:49 +0000
Message-ID: <331540.c2263247001@nixpkgs.nixlore.dev>
In-Reply-To: <331540@nixpkgs.nixlore.dev>
References: <331540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331540#issuecomment-2263247001
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to backport just the https://github.com/NixOS/nixpkgs/issues/214822 fix back to 24.05 since it confuses people so often.
