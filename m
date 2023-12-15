From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: add Guix home support
Date: Fri, 15 Dec 2023 06:17:37 +0000
Message-ID: <274192.c1857339482@nixpkgs.nixlore.dev>
In-Reply-To: <274192@nixpkgs.nixlore.dev>
References: <274192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274192#issuecomment-1857339482
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn’t `guix home reconfigure` create `.guix-home` itself? Why do it again here?

Will this affect users who don’t use Guix Home? It’s optional, and it seems like the current implementation will fail to create a symlink if the user has never run `guix home`, but I’m not sure
