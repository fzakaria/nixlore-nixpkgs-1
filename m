From: "medv" <medv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ephemeralpg: 3.1 -> 3.3, fix for nixos-update's runner
Date: Thu, 18 Jan 2024 08:57:33 +0000
Message-ID: <281728.c1898056156@nixpkgs.nixlore.dev>
In-Reply-To: <281728@nixpkgs.nixlore.dev>
References: <281728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281728#issuecomment-1898056156
X-GitHub-Login: medv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you calculate that new hash? I did `nix-hash --type sha256 --base32 --flat` resulting in a hash compatible with the previously stated version, unsure what my other options were heh
