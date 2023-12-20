From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Use top-level ports in config check when needed
Date: Wed, 20 Dec 2023 12:43:50 +0000
Message-ID: <275633.c1864412270@nixpkgs.nixlore.dev>
In-Reply-To: <275633@nixpkgs.nixlore.dev>
References: <275633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275633#issuecomment-1864412270
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it locally with `sudo nixos-rebuild -I nixpkgs=/home/b/src/nix/nixpkgs test` and it worked! I tried both with and without specifying `port` within the `localAddresses` item.
