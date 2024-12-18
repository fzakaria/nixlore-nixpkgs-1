From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: use hasSharedLibraries instead of isStatic
Date: Wed, 18 Dec 2024 16:23:25 +0000
Message-ID: <362848.c2551758736@nixpkgs.nixlore.dev>
In-Reply-To: <362848@nixpkgs.nixlore.dev>
References: <362848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362848#issuecomment-2551758736
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of packages check it to e.g. tell CMake not to try to build shared libraries.
