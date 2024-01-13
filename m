From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Sat, 13 Jan 2024 10:19:58 +0000
Message-ID: <278187.rc1451437315@nixpkgs.nixlore.dev>
In-Reply-To: <278187.rc1451434536@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev> <278187.rc1451434536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#discussion_r1451437315
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix

Damn I'm not even sure what to suggest upstream. The thing is, `CDLL("libcuda.so")` is much less broken than `CDLL(find_library("libcuda.so"))`
