From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: init at 2024-01-22
Date: Thu, 25 Jan 2024 17:02:47 +0000
Message-ID: <283651.c1910623174@nixpkgs.nixlore.dev>
In-Reply-To: <283651@nixpkgs.nixlore.dev>
References: <283651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283651#issuecomment-1910623174
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, will add you to the maintainer list.

It is not using the GPU for computation, the cccl/thrust dependency is just a parallel implementation of c++ algorithms (slightly more than the c++17 parallel algorithms). In fact, I can do a fetchFromGitHub to fetch the source repo of thrust, licensed under Apache 2.0, and avoid the cuda cccl dependency. Just not sure if this is desirable.
