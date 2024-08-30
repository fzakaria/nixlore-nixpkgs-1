From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SDL2_image" package does not have access to SDL.h header
Date: Fri, 30 Aug 2024 16:50:37 +0000
Message-ID: <338423.c2321960513@nixpkgs.nixlore.dev>
In-Reply-To: <338423@nixpkgs.nixlore.dev>
References: <338423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338423#issuecomment-2321960513
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you don't need gnumake or gcc (and probably not libgcc either) in your shell, those are already provided by stdenv.
