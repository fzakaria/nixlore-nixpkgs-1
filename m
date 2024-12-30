From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blender
Date: Mon, 30 Dec 2024 21:38:26 +0000
Message-ID: <369456.c2565940985@nixpkgs.nixlore.dev>
In-Reply-To: <369456@nixpkgs.nixlore.dev>
References: <369456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369456#issuecomment-2565940985
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra wouldn’t build it anyway afaik as CUDA is unfree

Yeah, but most unfree packages have a top level reference, so one can reference them using `pkgs.something`. Blender CUDA is not the case so it's harder to test it.
