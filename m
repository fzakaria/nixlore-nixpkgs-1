From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Sun, 05 Jan 2025 00:02:13 +0000
Message-ID: <365718.c2571444657@nixpkgs.nixlore.dev>
In-Reply-To: <365718@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#issuecomment-2571444657
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@collares in 0.5.4 they refactored the entire make structure. On the cuda side according to the comment in here https://github.com/ollama/ollama/blob/main/Makefile#L14 they try to build for both. in the package.nix we choose based on what's on the system for cuda (that's how it was)

Looking at it now, I think maybe some more re-thinking needs to be done to match what the new make structure is doing.

EDIT: see https://github.com/NixOS/nixpkgs/blob/6084a826784ceea8a8d01fcb908f3a36a8215d53/pkgs/by-name/ol/ollama/package.nix#L90-L104
