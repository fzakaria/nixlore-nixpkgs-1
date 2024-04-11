From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common libcxx
Date: Thu, 11 Apr 2024 21:47:37 +0000
Message-ID: <303449.c2050609291@nixpkgs.nixlore.dev>
In-Reply-To: <303449@nixpkgs.nixlore.dev>
References: <303449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303449#issuecomment-2050609291
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idk what ofborg is on about, I used diff on `nix derivation show` between upstream and this PR and everything matches 1:1, including git. For whatever reason, it thinks something changed.
