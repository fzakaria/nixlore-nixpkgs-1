From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.eio_main: Unable to build without `ocamlPackages.uring` on linux and cannot override.
Date: Wed, 15 Jan 2025 16:02:16 +0000
Message-ID: <373872.c2593324164@nixpkgs.nixlore.dev>
In-Reply-To: <373872@nixpkgs.nixlore.dev>
References: <373872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373872#issuecomment-2593324164
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That kinda sucks. I wasn’t aware of the situation (I packaged Eio to _eventually_ use it, but haven’t yet). BTW, it is more common to use `final: prev:` over `self: super:` in overlays as the other wording is confusing.
