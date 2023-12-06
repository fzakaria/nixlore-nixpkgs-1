From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.20 -> 0.4.21
Date: Wed, 06 Dec 2023 07:35:03 +0000
Message-ID: <272227.c1842257511@nixpkgs.nixlore.dev>
In-Reply-To: <272227@nixpkgs.nixlore.dev>
References: <272227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272227#issuecomment-1842257511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for doing this! The diff looks good to me. I'm currently traveling but are the failing packages currently failing on master? If so, I think we can merge

Yes !
- `aesera` fails too on master. Hence `aeppl` fails too because it has `aesera` as a dependency.
- `rlax` is broken on master as well
