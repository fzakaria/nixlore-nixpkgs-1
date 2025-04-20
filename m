From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] box2d: 2.4.2 -> 3.1.0
Date: Sun, 20 Apr 2025 16:36:06 +0000
Message-ID: <340470.rc2051761893@nixpkgs.nixlore.dev>
In-Reply-To: <340470.patch.a19141a6d034@nixpkgs.nixlore.dev>
References: <340470@nixpkgs.nixlore.dev> <340470.patch.a19141a6d034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340470#discussion_r2051761893
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix

My personal opinion is that whenever we can we should be maintaining just one Nix expression `callPackage`-d or `overrideAttrs`-ed with different arguments, because this way we implicitly test their stability wrto overrides. Ofc there's no consensus around that and this comment is not blocking
