From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.28.0 -> 0.29.2
Date: Mon, 25 Nov 2024 00:51:01 +0000
Message-ID: <358789.r2456922870@nixpkgs.nixlore.dev>
In-Reply-To: <358789@nixpkgs.nixlore.dev>
References: <358789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358789#pullrequestreview-2456922870
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built on aarch64-darwin. LGTM :+1:

``` bash
❯ nix build 'github:r-ryantm/nixpkgs/be27f0361a484afb7f1bbebe11'

❯ ./result/bin/regal version
Version:    0.29.2
Go Version: go1.23.3
Platform:   darwin/arm64
Commit:     0.29.2
Timestamp:  unknown
Hostname:   unknown
```

Reviewed-by: rinx <rinx@users.noreply.github.com>
