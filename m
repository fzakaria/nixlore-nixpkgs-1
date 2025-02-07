From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hyprpanel
Date: Fri, 07 Feb 2025 05:42:59 +0000
Message-ID: <350324.c2641995128@nixpkgs.nixlore.dev>
In-Reply-To: <350324@nixpkgs.nixlore.dev>
References: <350324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350324#issuecomment-2641995128
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will gladly appreciate your feedback on https://github.com/NixOS/nixpkgs/pull/379994

To use hyprpanel from it, just do
```sh
nix build github:PerchunPak/nixpkgs/hyprpanel#hyprpanel
./result/bin/hyprpanel
```

No declarative solution ATM, but I am already testing a home-manager module
