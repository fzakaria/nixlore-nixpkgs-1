From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Mon, 17 Mar 2025 13:55:35 +0000
Message-ID: <386878.c2729608644@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#issuecomment-2729608644
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just start by doing something like this https://git.dgnum.eu/DGNum/infrastructure/src/branch/main/modules/nixos/openbao/default.nix, and get that merged, and after that we can iterate on it. I'm willing to do that in a superseding PR and add support for the web UI if anyone is interested in that?
