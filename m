From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: file 'nixpkgs/nixos' was not found in the Nix search path (add it using $NIX_PATH or -I)
Date: Thu, 17 Oct 2024 08:44:16 +0000
Message-ID: <348970.c2418930236@nixpkgs.nixlore.dev>
In-Reply-To: <348970@nixpkgs.nixlore.dev>
References: <348970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348970#issuecomment-2418930236
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakes don't support taking stuff from NIX_PATH impurely. You're supposed to pass flake inputs explicitly.

This is user error, not a Nixpkgs issue. If you need help, please create a post in one of the help channels.
