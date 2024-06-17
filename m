From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rioxarray: disable failing tests on aarch64-linux
Date: Mon, 17 Jun 2024 12:17:51 +0000
Message-ID: <320524.c2173246360@nixpkgs.nixlore.dev>
In-Reply-To: <320524@nixpkgs.nixlore.dev>
References: <320524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320524#issuecomment-2173246360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 320524` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist

  4 packages built:

- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
