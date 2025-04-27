From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ferdium: Autostarts even though not part of active system generation
Date: Sun, 27 Apr 2025 16:01:59 +0000
Message-ID: <402309.c2833525681@nixpkgs.nixlore.dev>
In-Reply-To: <402309@nixpkgs.nixlore.dev>
References: <402309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402309#issuecomment-2833525681
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a problem with nixos design.

Okay, thanks for the analysis.

Would you know how to _remove_ the `ferdium` package from such an affected system? I tried `nix store gc` and `nix-collect-garbage`, which cleaned up some stuff, but it didn't cover `ferdium`.
