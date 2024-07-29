From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.inotify: drop nose dependency; modernize
Date: Mon, 29 Jul 2024 11:48:11 +0000
Message-ID: <330776.r2204707657@nixpkgs.nixlore.dev>
In-Reply-To: <330776@nixpkgs.nixlore.dev>
References: <330776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330776#pullrequestreview-2204707657
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream is [pretty](https://github.com/dsoprea/PyInotify/issues) [dead](https://github.com/dsoprea/PyInotify/pulls). The only user of this in‐tree is `lxd-image-server`, which hasn’t been updated since it was first added, but it does have a NixOS module…

@mkg20001 @aanderse Hi! Do you still use `lxd-image-server`? Is it still relevant in the Incus era?
