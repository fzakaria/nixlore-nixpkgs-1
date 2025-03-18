From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Tue, 18 Mar 2025 16:31:33 +0000
Message-ID: <386495.c2733930854@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2733930854
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think it makes sense to propagate optional dependencies that are not used by a lot of things.
