From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Thu, 15 Feb 2024 17:25:40 +0000
Message-ID: <288422.c1946675548@nixpkgs.nixlore.dev>
In-Reply-To: <288422@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#issuecomment-1946675548
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push patches CMakeLists.txt so that the configuration options are added as public compile definition properties to the CMake targets. This avoids using a custom hook with NIX_CFLAGS_COMPILE.
