From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway display scaling is broken when using flakes
Date: Fri, 06 Sep 2024 01:54:27 +0000
Message-ID: <339933.c2333035807@nixpkgs.nixlore.dev>
In-Reply-To: <339933@nixpkgs.nixlore.dev>
References: <339933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339933#issuecomment-2333035807
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, there should not be any "conversion" you do when switching to flakes.
All you do is create one extra file, `flake.nix`, then generate its corresponding lockfile, which should take all of about 5 minutes.
I've provided some instructions in https://github.com/eclairevoyant/flake-migration/blob/main/nixos.md
