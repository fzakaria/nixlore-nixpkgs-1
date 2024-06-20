From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv/freebsd: revive
Date: Thu, 20 Jun 2024 06:25:45 +0000
Message-ID: <311795.c2179912333@nixpkgs.nixlore.dev>
In-Reply-To: <311795@nixpkgs.nixlore.dev>
References: <311795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311795#issuecomment-2179912333
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notable: my freebsd nix doesn't seem to have xz or even gz support so I left it uncompressed. it's about 1.2GiB rn, but with https://github.com/NixOS/nixpkgs/pull/321150 it'll be probably around 1.0GiB
