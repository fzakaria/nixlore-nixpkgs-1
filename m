From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.{atd,atdgen-runtime, ...}: 2.15.0 -> 2.16.0
Date: Tue, 11 Feb 2025 05:54:53 +0000
Message-ID: <378289.c2649868737@nixpkgs.nixlore.dev>
In-Reply-To: <378289@nixpkgs.nixlore.dev>
References: <378289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378289#issuecomment-2649868737
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The many OCaml packages in nixpkgs depend on `atdgen`. So if we don't keep version 2.15, we need to patch the dune file of these to change `atdgen` to `atdgen-runtime`. This seems complicated to me.
