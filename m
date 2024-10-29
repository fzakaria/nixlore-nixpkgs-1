From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The cause of reproducibility problem of bazel build in jaxlib
Date: Tue, 29 Oct 2024 10:32:05 +0000
Message-ID: <321920.c2443837551@nixpkgs.nixlore.dev>
In-Reply-To: <321920@nixpkgs.nixlore.dev>
References: <321920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321920#issuecomment-2443837551
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep we currently have a hash mismatch, in 24.11 or 24.05

Oh! I didn't backport https://github.com/NixOS/nixpkgs/pull/323681

>  in 24.11

You mean unstable? Seems to work in hydra:

https://hydra.nix-community.org/job/nixpkgs/cuda/python3Packages.jaxlib.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.jaxlib.x86_64-linux
