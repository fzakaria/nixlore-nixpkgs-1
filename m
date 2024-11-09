From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sat, 09 Nov 2024 23:55:01 +0000
Message-ID: <306767.c2466514328@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2466514328
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NUR is not a great solution IMHO. It's also going away pretty soon last I've heard because nobody is maintaining it.

You can absolutely make a flake or whatever for this. Perhaps even upstream. I don't think we need to get Nixpkgs maintainers involved in that in any way; you can just do that on your own without our input. We're just here to gatekeep Nixpkgs ;)

Since you didn't intend for this to be built on NixOS infra anyways, you wouldn't lose anything by doing that either. Other than discoverability of course.
