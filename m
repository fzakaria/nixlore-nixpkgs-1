From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: fix build
Date: Sat, 05 Oct 2024 14:23:34 +0000
Message-ID: <344811.c2395075243@nixpkgs.nixlore.dev>
In-Reply-To: <344811@nixpkgs.nixlore.dev>
References: <344811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344811#issuecomment-2395075243
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [l4l/yofi@09901e7](https://github.com/l4l/yofi/commit/09901e75cbdf2147553ab888adde480e57baa0d1) would be a better candidate. I'd recommend continuing to pull it in as a patch though, since unstable versions can introduce issues we don't intend

I just realized that I tried, because of `flake.nix` caused the patch to fail, so I used a fork commit.
