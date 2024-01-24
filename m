From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 12:40:10 +0000
Message-ID: <283447.c1908047452@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1908047452
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Livebook dependency mechanism is built on top of `Mix.install` and that wouldn't be included in erts.
