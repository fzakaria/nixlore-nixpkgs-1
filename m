From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Sun, 03 Mar 2024 20:14:03 +0000
Message-ID: <292873.r1913072965@nixpkgs.nixlore.dev>
In-Reply-To: <292873@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#pullrequestreview-1913072965
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! I built with `nix-build -E 'with import ./. {}; tabby.override { acceleration = "rocm"; }'`, and `./result/bin/tabby serve --model TabbyML/StarCoder-1B --device rocm` appeared to work fine.

What's the purpose of the `modelDownload` config? I didn't explicitly run `tabby download`, it just downloaded it automatically.
