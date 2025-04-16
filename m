From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix build: `set -xe` leaks outside buildPhase
Date: Wed, 16 Apr 2025 19:44:43 +0000
Message-ID: <399303.c2810589130@nixpkgs.nixlore.dev>
In-Reply-To: <399303@nixpkgs.nixlore.dev>
References: <399303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399303#issuecomment-2810589130
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in fact nixpkgs internal stuff and not nix stuff. Not sure if this is a bug but rather an implementation detail of all the build code, we need to run in nixpkgs.
