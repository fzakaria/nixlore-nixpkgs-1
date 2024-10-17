From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: optionally hide buy button
Date: Thu, 17 Oct 2024 00:30:31 +0000
Message-ID: <349147.rc1803956534@nixpkgs.nixlore.dev>
In-Reply-To: <349147.rc1803948250@nixpkgs.nixlore.dev>
References: <349147@nixpkgs.nixlore.dev> <349147.rc1803948250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349147#discussion_r1803956534
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix

I think reworking the package is a good idea. I recently had to apply a package to the server and noticed that I sort of got lucky that I could apply it. It probably makes sense to structure each package so that patches and tweaks can be applied in an obvious way to each component separately.
