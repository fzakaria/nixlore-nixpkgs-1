From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 18:09:00 +0000
Message-ID: <420257.c3009376303@nixpkgs.nixlore.dev>
In-Reply-To: <420257@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#issuecomment-3009376303
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, we have time. Tbh i see no issue in merging this as-is and dropping after, you already did all the work and someone that needs this for their personal config gets a nicer package XD.

As to the SDL_sound (SDL1 sound that is), `dosbox-next` is on SDL2 but does not depend on SDL2_sound, while dosbox is on SDL1 and depends on SDL_sound. Might be worthwhile poking that too (checking why no SDL2_sound is needed for dosbox-next), and maybe getting the dosbox users updated to dosbox-next if that is better maintained.
