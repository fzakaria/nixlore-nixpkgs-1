From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim cannot be built on darwin
Date: Fri, 10 Jan 2025 11:15:18 +0000
Message-ID: <372032.c2582464903@nixpkgs.nixlore.dev>
In-Reply-To: <372032@nixpkgs.nixlore.dev>
References: <372032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372032#issuecomment-2582464903
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`moderngl` doesn't build for me on the Community Darwin builder as `glcontext` is also marked as linux-only.

On Hydra `msqspec` seems fine for [darwin](https://hydra.nixos.org/eval/1810939?filter=msgspec&compare=1810934&full=).
