From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghostty: Error When Installing Through nix-env
Date: Fri, 11 Apr 2025 19:34:11 +0000
Message-ID: <397822.c2797863211@nixpkgs.nixlore.dev>
In-Reply-To: <397822@nixpkgs.nixlore.dev>
References: <397822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397822#issuecomment-2797863211
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about trying to install `kitty` via `nix-env`? We use basically the same mechanism that `kitty` does to bring in the `terminfo` package (in fact that's where I copied it from).
