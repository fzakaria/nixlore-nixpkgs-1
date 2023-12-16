From: "tomeon" <tomeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: pass activation scripts as files to avoid "Argument list too long" error
Date: Sat, 16 Dec 2023 17:07:44 +0000
Message-ID: <274765.c1858873122@nixpkgs.nixlore.dev>
In-Reply-To: <274765@nixpkgs.nixlore.dev>
References: <274765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274765#issuecomment-1858873122
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo-culting some OfBorg stuff from [a recent-ish PR touching the same areas](https://github.com/NixOS/nixpkgs/pull/237040#issuecomment-1585669811)...:

@ofborg test switchTest
@ofborg test simple 
@ofborg test nixos-rebuild-specialisations
