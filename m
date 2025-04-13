From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils: not reproducible
Date: Sun, 13 Apr 2025 17:35:00 +0000
Message-ID: <276433.c2800045603@nixpkgs.nixlore.dev>
In-Reply-To: <276433@nixpkgs.nixlore.dev>
References: <276433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276433#issuecomment-2800045603
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3pleX-dev just run something like that and wait :)

`(set -e; while :; do nix-build -A jfsutils --check; done)`

This can take a long time to reproduce, but I think it always reproduced for me in under two hours
