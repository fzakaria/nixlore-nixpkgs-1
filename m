From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 20:36:45 +0000
Message-ID: <272532.c1843651109@nixpkgs.nixlore.dev>
In-Reply-To: <272532@nixpkgs.nixlore.dev>
References: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843651109
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works if you do `"${pkgs.writeTextDir …}/Caddyfile"` as demonstrated here: https://github.com/NixOS/nixpkgs/blob/583eaca796b40d068136169b9e160214cc473ee5/nixos/tests/caddy.nix#L52-L56
But it's ugly.
