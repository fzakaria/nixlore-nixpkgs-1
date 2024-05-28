From: "EricWF" <EricWF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 28 May 2024 06:01:51 +0000
Message-ID: <304141.c2134406370@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2134406370
X-GitHub-Login: EricWF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this bit of output is the key:

> ignoring nonexistent directory "/nix/store/r0xch7m9d9kx40b501xbqhxnycrh3w62-clang-wrapper-19.0.0-unstable-2024-05-26/resource-root/include"

My guess is that's the directory where `stddef.h` is meant to live.
