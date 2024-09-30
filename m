From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 30 Sep 2024 17:18:06 +0000
Message-ID: <283813.c2383756162@nixpkgs.nixlore.dev>
In-Reply-To: <283813@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#issuecomment-2383756162
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can i move it to `pkgs/by-name` since it is uses `qt6.callPackage`?

I think so, you take `qt6` as an argument and refer to the qt libraries by `qt6.qtbase`, for instance. See [this package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/wh/where-is-my-sddm-theme/package.nix).

> Seems as though the latest commit in the dev branch works ok for me (still seems a little worse? but very hard to quantify). I will bump it to that version

Thanks for your sacrifice : )
