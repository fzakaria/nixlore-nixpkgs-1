From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Mon, 25 Nov 2024 19:59:36 +0000
Message-ID: <357681.c2498916932@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2498916932
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda prefer the fallback happening from left to right, but you're right that usually functions in Nix are written with partial application in mind, in which case it makes sense for the fallback value to come first. `lib.fallbackTo`/`lib.defaultTo` are definitely more fitting names imo if we go with that variant.

I'm happy to change it to any of these if there's consensus.
