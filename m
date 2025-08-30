From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sat, 30 Aug 2025 07:29:08 +0000
Message-ID: <409797.c3239031803@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3239031803
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem in `nix-env` doesn't manifest until you force it to print meta, so it's easy to miss.
