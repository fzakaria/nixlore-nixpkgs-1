From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-recording: 0.13.1 -> 0.13.2
Date: Mon, 22 Jul 2024 17:40:32 +0000
Message-ID: <329024.c2243483420@nixpkgs.nixlore.dev>
In-Reply-To: <329024@nixpkgs.nixlore.dev>
References: <329024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329024#issuecomment-2243483420
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329024` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.okta
- python311Packages.okta.dist
- python311Packages.pytrends
- python311Packages.pytrends.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python312Packages.okta
- python312Packages.okta.dist
- python312Packages.pytrends
- python312Packages.pytrends.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist

  10 packages built:

- buku
- buku.dist
- python311Packages.pystac
- python311Packages.pystac.dist
- python311Packages.pytest-recording
- python311Packages.pytest-recording.dist
- python312Packages.pystac
- python312Packages.pystac.dist
- python312Packages.pytest-recording
- python312Packages.pytest-recording.dist

python3.11-rio-tiler-6.6.1 fails on master anyway for `aarch64-darwin`  https://hydra.nixos.org/build/267078876
