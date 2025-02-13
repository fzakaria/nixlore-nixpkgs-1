From: "blaix" <blaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gren
Date: Thu, 13 Feb 2025 18:48:50 +0000
Message-ID: <344528.c2657454543@nixpkgs.nixlore.dev>
In-Reply-To: <344528@nixpkgs.nixlore.dev>
References: <344528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344528#issuecomment-2657454543
X-GitHub-Login: blaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of gren is distributed via npm. The latest haskell binary is not meant to be used directly, so if the nix package is updated you'll get a binary that won't work. We have a flake that installs the npm package here: https://github.com/gren-lang/nix/blob/main/flake.nix

I'm on the gren core team and would like to get gren into the official nix package registry but I'm not sure where to start. Any chance you could point me in the right direction for replacing the auto-generated package in https://github.com/NixOS/nixpkgs/pull/344666 ?
