From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Tue, 30 Jan 2024 01:41:25 +0000
Message-ID: <282184.c1915907193@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1915907193
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on the fix for `jaxlib-bin`. Not sure what is the best way to test it though. I am thinking about:

1. Create the fix in a branch
2. Create a `flake.nix` that points to that branch
3. Test `jaxlib-bin` with CUDA 11 and 12 on 3.9 through 3.12
