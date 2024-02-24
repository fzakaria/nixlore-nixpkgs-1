From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve mingw support sdl2
Date: Sat, 24 Feb 2024 19:04:04 +0000
Message-ID: <289993.c1962558726@nixpkgs.nixlore.dev>
In-Reply-To: <289993@nixpkgs.nixlore.dev>
References: <289993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289993#issuecomment-1962558726
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a dependee PR that makes the commit message part `ffmpeg will fail to compile without this change` actually true? (Because `nix-build -A pkgsCross.mingw32.ffmpeg` throws eval errors before and after this PR.)
