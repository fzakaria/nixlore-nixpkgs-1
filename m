From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] {tor,mullvad}-browser: 14.5.1 -> 14.5.2
Date: Wed, 21 May 2025 18:25:11 +0000
Message-ID: <409497.c2898857943@nixpkgs.nixlore.dev>
In-Reply-To: <409497@nixpkgs.nixlore.dev>
References: <409497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409497#issuecomment-2898857943
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a segfault on launch for this backport:

```console
❯ results/tor-browser-x86_64-linux/bin/tor-browser
/nix/store/mvacvzcwrn48jkaxkrdnp3bahs8pbs10-gvfs-1.57.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_variant_builder_init_static
Failed to load module: /nix/store/mvacvzcwrn48jkaxkrdnp3bahs8pbs10-gvfs-1.57.2/lib/gio/modules/libgvfsdbus.so
Exiting due to channel error.
Segmentation fault (core dumped)
```
