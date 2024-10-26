From: "Balssh" <Balssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 26 Oct 2024 20:36:39 +0000
Message-ID: <347222.c2439729406@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439729406
X-GitHub-Login: Balssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had somewhat of a similar problem while switch rebuilding with all my cores. It would get stuck and I had to specify less cores than my max number of cores for building. Not sure if that works with nix-build, but may be worth a try.
`sudo nixos-rebuild switch --cores <num>` -> `nix-build -A zen-browser --cores <num>`
