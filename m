From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgbm should be impure
Date: Sat, 28 Dec 2024 22:06:12 +0000
Message-ID: <269419.c2564492610@nixpkgs.nixlore.dev>
In-Reply-To: <269419@nixpkgs.nixlore.dev>
References: <269419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269419#issuecomment-2564492610
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just got hit by this because firefox loads libgbm via `LD_LIBRARY_PATH` and libEGL via `/run/opengl-driver`, which in turn load two different versions of libLLVM.

glad to see this is being worked on.
