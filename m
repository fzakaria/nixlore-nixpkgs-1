From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Fri, 02 Aug 2024 06:06:28 +0000
Message-ID: <313497.c2264629434@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2264629434
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out to be a [nix ux bug](https://github.com/NixOS/nix/issues/5836), lol

So anyway if you're using flakes and git for the config, and there are untracked files, it will evaluate differently with this `nixos-option` script unless you explicitly specify `git+file://` prefix
