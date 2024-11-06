From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Wed, 06 Nov 2024 15:55:40 +0000
Message-ID: <353952.rc1831289531@nixpkgs.nixlore.dev>
In-Reply-To: <353952.rc1830402222@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev> <353952.rc1830402222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#discussion_r1831289531
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix

Could potentially hack this out with `-Wno-error=register`
