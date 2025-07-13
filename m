From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request package Collections-C
Date: Sun, 13 Jul 2025 19:52:37 +0000
Message-ID: <424833.c3067268745@nixpkgs.nixlore.dev>
In-Reply-To: <424833@nixpkgs.nixlore.dev>
References: <424833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424833#issuecomment-3067268745
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect GCC isn't picking it up because your current derivation is producing a static object. As soon as you fix it up it should pick it up via `gcc -lcollectc` no problem.
