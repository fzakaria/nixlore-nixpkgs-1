From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-mss-9.0.2
Date: Sat, 30 Nov 2024 11:21:58 +0000
Message-ID: <353664.c2508928009@nixpkgs.nixlore.dev>
In-Reply-To: <353664@nixpkgs.nixlore.dev>
References: <353664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353664#issuecomment-2508928009
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix introduced with 10.0.0 (https://github.com/NixOS/nixpkgs/pull/359644) should probably be backported to 24.11. Hydra ran into the same issue https://hydra.nixos.org/build/279678302/ . Then I had the same error on my machine.
