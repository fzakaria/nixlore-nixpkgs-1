From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/foot: misc usability improvements of module
Date: Sat, 31 Aug 2024 15:27:12 +0000
Message-ID: <338636.c2322932850@nixpkgs.nixlore.dev>
In-Reply-To: <338636@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636#issuecomment-2322932850
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While not strictly necessary, I think it's nicer if the theme option doesn't break if a path is put in there.

This doesn't make sense to me. I added a theme option only because there are bundled theme config files. If a user wants to add a theme from other place they can simply use `include` directly. And the path can point to any config file. This makes the theme option a alias of include which makes no sense to me.
