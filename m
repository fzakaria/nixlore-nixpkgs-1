From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 10.4.0 -> 10.4.1
Date: Sun, 24 Mar 2024 23:27:43 +0000
Message-ID: <298016.c2016987272@nixpkgs.nixlore.dev>
In-Reply-To: <298016@nixpkgs.nixlore.dev>
References: <298016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298016#issuecomment-2016987272
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 12 x86_64:

```
error: hash mismatch in fixed-output derivation '/nix/store/jy31gg33m987f9am2gq3w76g7v1h5svw-grafana-10.4.1-go-modules.drv':
         specified: sha256-cNkMVLXp3hPMcW0ilOM0VlrrDX/IsZaze+/6qlTfmRs=
            got:    sha256-aIte9CZNA5U3c0VJn4xG5d3oKIY2xhPo9m/bU0i8RUw=
```
