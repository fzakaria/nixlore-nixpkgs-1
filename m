From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Tue, 21 May 2024 06:47:27 +0000
Message-ID: <310112.c2121870904@nixpkgs.nixlore.dev>
In-Reply-To: <310112@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#issuecomment-2121870904
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how do you test these? just try each ocaml-ng packageset manually? Do you have a script or tooling?

A mix of these: building updated packages for various versions of OCaml and running `nixpkgs-review`.
