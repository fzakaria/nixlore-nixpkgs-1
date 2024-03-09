From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: add rocm support
Date: Sat, 09 Mar 2024 18:21:19 +0000
Message-ID: <286723.c1986940396@nixpkgs.nixlore.dev>
In-Reply-To: <286723@nixpkgs.nixlore.dev>
References: <286723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286723#issuecomment-1986940396
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this and works as expected. Any reason this is not being merged even though it's already approved?

Btw on unrelated note, requiring the darwin things as inputs seems to break builds on non-darwin machines? Probably should be done similarly as in llama-cpp: https://github.com/NixOS/nixpkgs/blob/32146f31615787cc28af373e5bceaa256077b26c/pkgs/by-name/ll/llama-cpp/package.nix#L37-L43
