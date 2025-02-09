From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/starship: doesn't put binary in PATH
Date: Sun, 09 Feb 2025 18:09:46 +0000
Message-ID: <380540.c2646444066@nixpkgs.nixlore.dev>
In-Reply-To: <380540@nixpkgs.nixlore.dev>
References: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540#issuecomment-2646444066
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this can be seen as a bug or feature ? if the module works without polluting PATH, it might be seen as a better solution than adding one. It's easier to add the program than remove it in your nix code. Just add it to packages IMO.
