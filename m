From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Sun, 24 Dec 2023 18:20:35 +0000
Message-ID: <273942.c1868571527@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1868571527
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's more of a best practices thing to write code without undeclared dependencies, which is what a `lib` modification would tend to be.
You can assume that everything in the Nixpkgs `lib/` sticks around, but note that only the flake `lib` output contains anything NixOS related.
