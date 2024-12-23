From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] arpack: add ISO C binding and top arpack-mpi attribute
Date: Mon, 23 Dec 2024 10:14:01 +0000
Message-ID: <367463.c2559366170@nixpkgs.nixlore.dev>
In-Reply-To: <367463@nixpkgs.nixlore.dev>
References: <367463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367463#issuecomment-2559366170
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don't backport this yet -- it breaks darwin. https://hydra.nixos.org/build/282505341
> 
> it seems to add single precision api which Accelerate doesn't like so darwin needs to link with openblas.

will need to backport this PR https://github.com/NixOS/nixpkgs/pull/367594 for darwin
