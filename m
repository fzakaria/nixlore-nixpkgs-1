From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rioxarray: disable failing tests on aarch64-linux
Date: Mon, 17 Jun 2024 12:25:55 +0000
Message-ID: <320524.c2173262643@nixpkgs.nixlore.dev>
In-Reply-To: <320524@nixpkgs.nixlore.dev>
References: <320524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320524#issuecomment-2173262643
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 320524` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

`rio-tiler` is broken because its other dependency `color-operations` is also failing. I fixed it in another PR: https://github.com/NixOS/nixpkgs/pull/320527
