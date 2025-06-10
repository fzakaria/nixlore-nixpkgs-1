From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocmakelsp: wrap with cmake
Date: Tue, 10 Jun 2025 03:29:52 +0000
Message-ID: <414872.c2957575510@nixpkgs.nixlore.dev>
In-Reply-To: <414872@nixpkgs.nixlore.dev>
References: <414872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414872#issuecomment-2957575510
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When modifying CMakeLists.txt, you should run a CMake build to verify it works correctly. If the modification is so minor that it doesn't require CMake verification, then it probably isn't necessary to use neocmakelsp either. 

I have neocmakelsp installed globally and use `nix-direnv` to manage project dependencies like CMake. I want neocmakelsp to use the same version of CMake as the one used to build the project, rather than its bundled version
