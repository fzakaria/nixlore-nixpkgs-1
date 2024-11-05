From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add patch to fix `$PATH` for nix-darwin
Date: Tue, 05 Nov 2024 23:16:23 +0000
Message-ID: <352666.c2458388843@nixpkgs.nixlore.dev>
In-Reply-To: <352666@nixpkgs.nixlore.dev>
References: <352666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352666#issuecomment-2458388843
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it’s a trade‐off. But, on the other hand, this is the default behaviour of nix-darwin when using the default Zsh shell on macOS – this just made fish consistent with the other shells. It might be good to have an option on the nix-darwin side to opt in to reading `/etc/paths.d`, but in the meantime you can copy the block of code that’s made conditional here into your nix-darwin shell initialization options.
