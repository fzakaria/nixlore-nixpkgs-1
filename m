From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: blender
Date: Mon, 30 Dec 2024 18:33:00 +0000
Message-ID: <369456.c2565798029@nixpkgs.nixlore.dev>
In-Reply-To: <369456@nixpkgs.nixlore.dev>
References: <369456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369456#issuecomment-2565798029
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you paste here the build error?

There is no a top-level package for Blender with CUDA, only with ROCM so the build failure is not in hydra.

BTW until a solution appears you can use Blender with CUDA from the blender-bin flake.
