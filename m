From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: optionally hide buy button
Date: Thu, 17 Oct 2024 00:26:46 +0000
Message-ID: <349147.rc1803948250@nixpkgs.nixlore.dev>
In-Reply-To: <349147.patch.5a424fd5b8de@nixpkgs.nixlore.dev>
References: <349147@nixpkgs.nixlore.dev> <349147.patch.5a424fd5b8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349147#discussion_r1803948250
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix

My 2 cents is that this is probably better left as something for users to do themselves rather than a nixpkgs provided option. I don't think there is an official policy but most patches carried by nixpkgs are focused on getting packages to work properly in Nix/NixOS rather than actual functional changes.
