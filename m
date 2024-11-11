From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter notebook package is broken and service does not work
Date: Mon, 11 Nov 2024 01:03:47 +0000
Message-ID: <355046.c2467040440@nixpkgs.nixlore.dev>
In-Reply-To: <355046@nixpkgs.nixlore.dev>
References: <355046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355046#issuecomment-2467040440
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the case when enabled via nixos modules?
It works fine with `nix-shell` on master branch in my environment, but do you get the same error?
```
nix-shell -p 'python3.withPackages (ps: with ps; [jupyter])' --run 'jupyter notebook'
```
