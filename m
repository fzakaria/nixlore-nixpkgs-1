From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 14 Feb 2024 19:45:05 +0000
Message-ID: <288644.rc1489978589@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1489978589
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluta/package.nix b/pkgs/by-name/zl/zluta/package.nix

why take the entire `pkgs` as an argument, rather than just the `rustPlatform`? Have you tried scaffolding with `nix-init` and going from there?
