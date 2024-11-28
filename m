From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ollama` raises `cudaSetDevice err: 35` on startup
Date: Thu, 28 Nov 2024 13:55:01 +0000
Message-ID: <349617.c2506183289@nixpkgs.nixlore.dev>
In-Reply-To: <349617@nixpkgs.nixlore.dev>
References: <349617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349617#issuecomment-2506183289
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this still occur with the latest version of `ollama-cuda` in `nixpkgs-unstable` (ollama version `0.4.4`+)? Cuda has been tested and appears to work correctly with the new version (see #354969 and #359478 for more detail), so I would expect that this problem has been resolved now.
