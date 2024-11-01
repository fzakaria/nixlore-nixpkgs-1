From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml fails to build on hydra aarch64-darwin
Date: Fri, 01 Nov 2024 19:44:07 +0000
Message-ID: <350394.c2452486668@nixpkgs.nixlore.dev>
In-Reply-To: <350394@nixpkgs.nixlore.dev>
References: <350394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350394#issuecomment-2452486668
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build command causes this. In our overlays we don’t have the flakiness issue and we build OCaml with `make defaultentry`. There’s no need to run `make bootstrap`
