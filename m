From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 8 -> 9
Date: Tue, 05 Nov 2024 12:38:31 +0000
Message-ID: <352922.c2457061815@nixpkgs.nixlore.dev>
In-Reply-To: <352922@nixpkgs.nixlore.dev>
References: <352922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352922#issuecomment-2457061815
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if patching the crate is impossible, it should be possible to wrap fractal with a shell script called `bwrap` and which calls the real bwrap adding --ro-bind /nix /nix

Not impossible but this looks better. I'm testing it
