From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` on 23.05 fails apparently due to `jupyter-server`
Date: Mon, 20 Nov 2023 07:35:13 +0000
Message-ID: <268264.c1818380856@nixpkgs.nixlore.dev>
In-Reply-To: <268264@nixpkgs.nixlore.dev>
References: <268264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268264#issuecomment-1818380856
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried
>
> ```nix-shell -p 'python3.withPackages (ps: with ps; [notebook ])'```

As the log shows, this is not related to https://github.com/NixOS/nixpkgs/issues/255923, so that workaround would not work.
