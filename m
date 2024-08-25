From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Sun, 25 Aug 2024 23:52:25 +0000
Message-ID: <337345.c2309048726@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2309048726
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still changing the interface in a backwards‐incompatible way.

How? I've just renamed some options (adding a `mkRenamedOptionModule` for each one) and added some more.
The renames are inevitable if we want to deprecated the `sound` namespace.
The only breaking change is the `sound.mediaKeys`, which I agreed is too arbitrary and provides little value. For that I even added a `mkRemovedOptionModule`, neglected in the previous PR.
