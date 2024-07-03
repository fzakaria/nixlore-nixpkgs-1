From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: init at 1.0.0
Date: Wed, 03 Jul 2024 19:57:59 +0000
Message-ID: <313554.c2207119267@nixpkgs.nixlore.dev>
In-Reply-To: <313554@nixpkgs.nixlore.dev>
References: <313554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313554#issuecomment-2207119267
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I encourage you to avoid rec in favor of a top-level let in block? It's bad practice.

i don't think it matters much in this case as it has basically 0 effect on the expression. #315337 would probably be a better place to discuss it
