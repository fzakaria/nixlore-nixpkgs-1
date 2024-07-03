From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: init at 1.0.0
Date: Wed, 03 Jul 2024 17:14:38 +0000
Message-ID: <313554.c2206831099@nixpkgs.nixlore.dev>
In-Reply-To: <313554@nixpkgs.nixlore.dev>
References: <313554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313554#issuecomment-2206831099
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I encourage you to avoid rec in favor of a top-level `let in` block? It's bad practice.
