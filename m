From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: do not resolve Flake
Date: Mon, 07 Jul 2025 03:13:36 +0000
Message-ID: <422971.c3043354877@nixpkgs.nixlore.dev>
In-Reply-To: <422971@nixpkgs.nixlore.dev>
References: <422971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422971#issuecomment-3043354877
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is making a bad idea worse but what about `.resolvedUrl` from `nix flake metadata --json`?
