From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_ttf: mark vulnerable; appimageTools: drop SDL1
Date: Fri, 07 Feb 2025 15:57:41 +0000
Message-ID: <376376.c2643326668@nixpkgs.nixlore.dev>
In-Reply-To: <376376@nixpkgs.nixlore.dev>
References: <376376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376376#issuecomment-2643326668
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the longer-term plan for SDL_ttf, then? upgrade, patch, or drop?

SDL has compatibility layers to do SDL1 things via SDL2 and SDL2 things via SDL3 (including chaining SDL3 -> SDL2 -> SDL1). In an ideal world, we could eventually drop all of SDL1 in favor of SDL2+compat (and maybe even SDL3+compat). That would ideally include SDL_ttf. However, I am currently not knowledgeable enough to make that transition. Feel free to help out with that though!
