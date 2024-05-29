From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notesnook: 2.6.1 -> 3.0.6
Date: Wed, 29 May 2024 11:29:15 +0000
Message-ID: <314730.c2137185967@nixpkgs.nixlore.dev>
In-Reply-To: <314730@nixpkgs.nixlore.dev>
References: <314730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314730#issuecomment-2137185967
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
➜ nix run nixpkgs#sequelpro

error: unable to execute '/nix/store/gvckm7x4dz4hy6rnqv70dwkz38dyj5zg-sequel-pro-1.1.2/bin/sequel-pro': No such file or directory

➜  gvckm7x4dz4hy6rnqv70dwkz38dyj5zg-sequel-pro-1.1.2 tree -L 2
.
└── Applications
    └── Sequel Pro.app
```

This is standard behavior! Welp.
