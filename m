From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Tue, 16 Apr 2024 16:39:51 +0000
Message-ID: <299589.c2059510409@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2059510409
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the minimal test case and all of the additional info.

Compression always being on is due to the wrapper I added here:

https://github.com/NixOS/nixpkgs/blob/772dbad3d41932f08d44aaa63a571d4e26c5d143/pkgs/development/rocm-modules/6/llvm/stage-1/clang-unwrapped.nix#L42-L51
