From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Thu, 27 Mar 2025 23:19:34 +0000
Message-ID: <389204.c2759772877@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2759772877
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stephen-huan: do you know which environment variables from the `setEnv` cause the issue? They may not all be needed.

No clue, sorry. If I had to speculate, `HOST_CXX`? (Considering the difference should only be whether `gcc` or `clang` is used.)
