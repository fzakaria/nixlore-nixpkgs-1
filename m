From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veracrypt on hydra
Date: Mon, 29 Jan 2024 12:08:08 +0000
Message-ID: <284751.c1914561967@nixpkgs.nixlore.dev>
In-Reply-To: <284751@nixpkgs.nixlore.dev>
References: <284751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284751#issuecomment-1914561967
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/veracrypt/default.nix#L59

Hydra doesn't build unfree software, as that constitutes redistribution and opens up other issues. So it's intended.
