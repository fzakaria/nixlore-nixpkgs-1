From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Sat, 09 Nov 2024 13:45:21 +0000
Message-ID: <354768.c2466222253@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-2466222253
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may or may not be fixed on the current `staging-next` branch, if you’d like to test.

FWIW, @NixOS/darwin-core aka `lib.teams.darwin` maintains the Darwin `stdenv`, but you already pinged ⅓ of that team :)
