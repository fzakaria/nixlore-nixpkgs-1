From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Sat, 20 Apr 2024 20:59:05 +0000
Message-ID: <305391.c2067779681@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2067779681
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's load-bearing, but reading ["Writing packages providing pkg-config modules "](https://nixos.org/manual/nixpkgs/stable/#pkg-config-writing-packages) in the manual I noticed there's a `meta.pkgConfigModules = [ "rustls" ];` element for describing exported pkg config libs that should probably be included in the rustls-ffi derivation now.

Thanks, I forgot about that. Adjusted in the latest change.

Everything has been fixed, curl builds with rustls and it looks OK :+1:
