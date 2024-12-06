From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.4.1 -> 2.4.2
Date: Fri, 06 Dec 2024 16:16:49 +0000
Message-ID: <360507.c2523643776@nixpkgs.nixlore.dev>
In-Reply-To: <360507@nixpkgs.nixlore.dev>
References: <360507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360507#issuecomment-2523643776
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those errors usually mean that cmake is failing to find the exact version it wants of some dependency, so it tries to download and build on its own - which isn't going to work in a nix sandbox.  We'll probably have to do some version bumps in those other libraries to make mixxx build again.
