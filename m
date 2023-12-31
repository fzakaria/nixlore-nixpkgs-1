From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission_4-{qt,gtk}: fix darwin build, install darwin application bundle
Date: Sun, 31 Dec 2023 07:22:44 +0000
Message-ID: <271650.c1872765615@nixpkgs.nixlore.dev>
In-Reply-To: <271650@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650#issuecomment-1872765615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ofborg, The `x86_64-darwin` build fails just like on Hydra:

https://logs.ofborg.org/?key=nixos/nixpkgs.271650&attempt_id=e67d5ffe-1f8e-4473-892c-bb3c6d397dcd

https://hydra.nixos.org/build/243233975/nixlog/1/tail
