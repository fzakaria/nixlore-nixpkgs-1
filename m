From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc/keyd/default.conf` isn't an INI
Date: Sat, 28 Sep 2024 19:33:21 +0000
Message-ID: <345167.c2380874454@nixpkgs.nixlore.dev>
In-Reply-To: <345167@nixpkgs.nixlore.dev>
References: <345167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345167#issuecomment-2380874454
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing a good keyd configuration nix module (using nix best practices) is hard/impossible because it keyd doesn't use default file formats like toml, json, etc. It also depends on the order, so the nix language isn't very suitable for this. Just use extraConfig :)
