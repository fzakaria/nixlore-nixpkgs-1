From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Tue, 26 Nov 2024 17:49:59 +0000
Message-ID: <358029.c2501581880@nixpkgs.nixlore.dev>
In-Reply-To: <358029@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#issuecomment-2501581880
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the problem can be solved by using `ruff.bin` instead of `ruff` which doesn't bring in any python dependency or `PYTHON_PATH` (so you don't even need the `runCommand` wrapper like I suggested earlier).
