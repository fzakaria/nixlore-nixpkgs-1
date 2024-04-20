From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: init at unstable-2024-02-08
Date: Sat, 20 Apr 2024 09:51:31 +0000
Message-ID: <274481.c2067622192@nixpkgs.nixlore.dev>
In-Reply-To: <274481@nixpkgs.nixlore.dev>
References: <274481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-2067622192
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attic-server isn't being built by hydra for aarch64-linux for some reason: https://hydra.nixos.org/eval/1805789?filter=attic-server&compare=1805780&full=
attic-client is fine
