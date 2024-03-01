From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fcitx5: 5.1.7 -> 5.1.8
Date: Fri, 01 Mar 2024 14:16:48 +0000
Message-ID: <292595.c1973284112@nixpkgs.nixlore.dev>
In-Reply-To: <292595@nixpkgs.nixlore.dev>
References: <292595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292595#issuecomment-1973284112
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

测试 by `nix build --impure --expr 'with (builtins.getFlake "/home/vonfry/repos/nixpkgs").outputs.legacyPackages.x86_64-linux; fcitx5-with-addons.override { addons = [ fcitx5-rime ]; }'`
