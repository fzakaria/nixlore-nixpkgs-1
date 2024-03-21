From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/repart-image: refactor to use mkDerivation instead of runCommand
Date: Thu, 21 Mar 2024 10:28:26 +0000
Message-ID: <297224.c2011865811@nixpkgs.nixlore.dev>
In-Reply-To: <297224@nixpkgs.nixlore.dev>
References: <297224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297224#issuecomment-2011865811
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

small amendment: the repart flag `--empty=create` can now be removed by setting `emptyCreate = false` with `override`, this makes it easier to continue building an image that was prepared with `--defer-partitions` without having to filter the list of parameters in `overrideAttrs`
