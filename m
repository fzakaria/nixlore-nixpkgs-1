From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] SDL1: drop; update SDL_{image,mixer,net,ttf}
Date: Sun, 09 Mar 2025 17:29:33 +0000
Message-ID: <274836.c2708975652@nixpkgs.nixlore.dev>
In-Reply-To: <274836@nixpkgs.nixlore.dev>
References: <274836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274836#issuecomment-2708975652
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the context, I will oppose _dropping_ SDL1 without an actual problem building it, even if there is a theoretical (not a relevant one for the remaining retro games using the library) vulnerability, but I didn't complain about vulnerability marking because fine, you could imagine a scenario where this counts.

Thanks for checking that the corresponding code path is not in SDL1 SDL_ttf!
