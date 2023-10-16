From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusc-sh: init at 1.0.2
Date: Mon, 16 Oct 2023 17:23:17 +0000
Message-ID: <261434.c1764936756@nixpkgs.nixlore.dev>
In-Reply-To: <261434@nixpkgs.nixlore.dev>
References: <261434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261434#issuecomment-1764936756
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The github page says it requires curl and dd are required (among others). Have you tested this?

This.
It might be useful to wrap your derivation using  [`pkgs.writeShellApplication`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellApplication), and to add all runtime dependencies (then it'll also work for users who don't have bash on their path).
