From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix nix develop
Date: Mon, 09 Dec 2024 23:31:18 +0000
Message-ID: <363672.c2529781136@nixpkgs.nixlore.dev>
In-Reply-To: <363672@nixpkgs.nixlore.dev>
References: <363672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363672#issuecomment-2529781136
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminds me that the `nix develop`/`stdenv` coupling is Very Bad.
- Tracking issue: https://github.com/NixOS/nix/issues/7501
- Would love some help with: https://github.com/NixOS/nixpkgs/pull/330822 (Nixpkgs committers can push)

(simplest root cause was https://github.com/NixOS/nix/pull/11921, fwiw)
