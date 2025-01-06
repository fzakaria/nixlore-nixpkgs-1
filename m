From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Mon, 06 Jan 2025 14:21:06 +0000
Message-ID: <371458.c2573212128@nixpkgs.nixlore.dev>
In-Reply-To: <371458@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#issuecomment-2573212128
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly https://github.com/NixOS/nixpkgs/pull/335653 , with a few modifications:

- fixes "cannot coerce integer to a string"
- adds an `environmentFile` option, for setting sensitive environment variables
- updates the `/var/lib/lubelogger/wwwroot` symlinks when the nix package is updated 
- hardens the systemd configuration
