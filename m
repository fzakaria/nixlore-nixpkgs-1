From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-graphene: fix dependency on graphene
Date: Thu, 19 Oct 2023 16:05:25 +0000
Message-ID: <262103.c1771294923@nixpkgs.nixlore.dev>
In-Reply-To: <262103@nixpkgs.nixlore.dev>
References: <262103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262103#issuecomment-1771294923
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot figure out for the life of me how to test this. Specifically, it's quite unclear how to regenerate `pkgs/development/haskell-modules/hackage-packages.nix` without updating the entire Hackage snapshot
