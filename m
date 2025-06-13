From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] game-music-emu: 0.6.3 -> 0.6.4 | source migration
Date: Fri, 13 Jun 2025 12:06:31 +0000
Message-ID: <415836.c2970186148@nixpkgs.nixlore.dev>
In-Reply-To: <415836@nixpkgs.nixlore.dev>
References: <415836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415836#issuecomment-2970186148
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Need to check if the below are still needed.
> 
> ` cmakeFlags = [ "-DENABLE_UBSAN=OFF" ];`

Now disabled by default ([commit](https://github.com/libgme/game-music-emu/commit/f0825e4e0d00e11ac6982da41b424f0865cd53b6)) so safe to remove.
