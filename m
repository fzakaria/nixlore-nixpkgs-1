From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters.useLibsFrom: use targetStdenv.cc.override
Date: Tue, 16 Jan 2024 19:28:11 +0000
Message-ID: <281371.rc1453914967@nixpkgs.nixlore.dev>
In-Reply-To: <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
References: <281371@nixpkgs.nixlore.dev> <281371.patch.e871fcf85965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281371#discussion_r1453914967
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix

Making it a single attrset prevents one from using the partially applied form (`useGoodLibs = useLibsFrom stdenv; compatStdenv = useGoodLibs gcc10Stdenv`). The partially applied form with two attrsets might be a bit mouthful
