From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: fix build against nix 2.24
Date: Mon, 18 Nov 2024 21:47:20 +0000
Message-ID: <355745.c2484199291@nixpkgs.nixlore.dev>
In-Reply-To: <355745@nixpkgs.nixlore.dev>
References: <355745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355745#issuecomment-2484199291
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This effort would have been better spent on https://github.com/NixOS/nixpkgs/pull/313497 as nixos-option is a reimplementation of a bunch of the nix CLI front-end and is a giant pile of bad code. We should just get rid of it being a C++ API client and use the CLI and Nix expressions.

Nevertheless, thanks for fixing the dependency in the default closure!
