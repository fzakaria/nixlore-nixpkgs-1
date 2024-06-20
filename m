From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: 0.7.5 -> 1.0.3
Date: Thu, 20 Jun 2024 15:54:28 +0000
Message-ID: <315143.c2181035329@nixpkgs.nixlore.dev>
In-Reply-To: <315143@nixpkgs.nixlore.dev>
References: <315143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315143#issuecomment-2181035329
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the point of this package now if it doesn't produce any themes in `$out`?
```
[kranzes@pongo ~/.cache/nixpkgs-review/pr-315143/results/catppuccin-gtk]$ tree
.
└── share
    └── themes

3 directories, 0 files
```

Edit: It seems there was a build failure, why was this merged?

https://hydra.nixos.org/build/263568619/log
