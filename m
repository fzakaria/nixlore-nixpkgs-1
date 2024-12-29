From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Sun, 29 Dec 2024 23:29:55 +0000
Message-ID: <368091.c2564866036@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2564866036
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the build with this commit: https://github.com/bendlas/nixpkgs/commit/a468e26caae2de75d7d7b15de30f2a146b7c5b0e

also relevant: https://github.com/NixOS/nix/pull/12105
