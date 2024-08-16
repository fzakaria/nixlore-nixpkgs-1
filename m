From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix darwin
Date: Fri, 16 Aug 2024 18:53:09 +0000
Message-ID: <329653.c2293999961@nixpkgs.nixlore.dev>
In-Reply-To: <329653@nixpkgs.nixlore.dev>
References: <329653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329653#issuecomment-2293999961
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to https://github.com/zed-industries/zed/pull/13343/commits/d47ccdb83b298930c34e608d30565f86e5938992, currently fails to build:

```
install: skipping file '/dev/fd/63', as it was replaced while being copied
ln: failed to create symbolic link '/nix/store/m0mhskjpmdysjr5fqx555jz1pbldhpfq-cargo-vendor-dir/cpal-0.15.3/hrvr4nc3q9yk3sjcal4cpghzi4mq4r41-cpal-0.15.3': Permission denied
```
