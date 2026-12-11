From: "Zentheon" <Zentheon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.etc` cannot accept a directory as `source` with `mode` not equal to `"symlink"`
Date: Fri, 11 Dec 2026 17:29:08 +0000
Message-ID: <200744.c7628918298@nixpkgs.nixlore.dev>
In-Reply-To: <200744@nixpkgs.nixlore.dev>
References: <200744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200744#issuecomment-7628918298
X-GitHub-Login: Zentheon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the [`config.system.etc.overlay`](https://search.nixos.org/options?channel=unstable&query=system.etc.overlay&type=options) option is also incompatible. (errors at [this cp command](https://github.com/NixOS/nixpkgs/blob/cf61dc71cb7405550a4ce91d4aa5342347a79c11/nixos/modules/system/etc/etc.nix#L401)). Would be particularly nice for creating writable bind mounts when disabling `mutable`
