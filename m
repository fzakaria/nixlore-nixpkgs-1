From: "Hajitorus" <Hajitorus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Sat, 28 Dec 2024 03:50:00 +0000
Message-ID: <368672.c2564159713@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2564159713
X-GitHub-Login: Hajitorus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build succeeds:

`nix build github:NixOS/nixpkgs/585f76290ed66a3fdc5aae0933b73f9fd3dca7e3#rocmPackages.llvm.libc`

Build fails:

`nix build github:NixOS/nixpkgs/fc9c33366b98237cc759cdd90ef6058f5a1cb9dd#rocmPackages.llvm.libc`.

Looks like https://github.com/NixOS/nixpkgs/pull/361878? Sorry, I'm not sure I have the resources to bisect which of the staging-next commits changed expectations here.
