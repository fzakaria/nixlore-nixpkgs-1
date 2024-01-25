From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: init at 2024-01-22
Date: Thu, 25 Jan 2024 16:54:37 +0000
Message-ID: <283651.c1910608044@nixpkgs.nixlore.dev>
In-Reply-To: <283651@nixpkgs.nixlore.dev>
References: <283651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283651#issuecomment-1910608044
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression looks OK.

If you want, you could add me as a maintainer, to have ofborg nag me about merging the updates… can't speak for the others (but presumably sooner or later this build system will happen to be in the stable version)

I think binaries from CUDA distribution might indeed be under CUDA EULA even if the source is better licensed? It would be unfortunate have only OpenSCAD version that touches unfree binary distributions or is limited in the GPUs it agrees to use. I guess it is not pressing until this is the stable version, but well, eventually…
