From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/starship: add presets
Date: Thu, 16 Nov 2023 13:12:08 +0000
Message-ID: <267440.r1734339253@nixpkgs.nixlore.dev>
In-Reply-To: <267440@nixpkgs.nixlore.dev>
References: <267440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267440#pullrequestreview-1734339253
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IFD can be avoided by merging the files with a script inside `pkgs.runCommand`. Something like [`yaml-merge`](https://github.com/abbradar/yaml-merge), but it needs to be adapted to work with `toml`.
