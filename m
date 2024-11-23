From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libretro.citra.src
Date: Sat, 23 Nov 2024 11:58:38 +0000
Message-ID: <356701.c2495454732@nixpkgs.nixlore.dev>
In-Reply-To: <356701@nixpkgs.nixlore.dev>
References: <356701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356701#issuecomment-2495454732
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed in https://github.com/NixOS/nixpkgs/pull/357228, since I updated `libretro/citra` to use a newer commit that redirects to mirrors to the submodules that still exist.

We eventually need to replace `libretro/citra` with something more maintained, but this should fix the issue for now.
