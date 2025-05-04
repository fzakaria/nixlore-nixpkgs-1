From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix standalone on MacOS's system string is `arm64-apple-darwin` and not `aarch64-darwin`
Date: Sun, 04 May 2025 19:59:47 +0000
Message-ID: <401364.c2849390832@nixpkgs.nixlore.dev>
In-Reply-To: <401364@nixpkgs.nixlore.dev>
References: <401364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401364#issuecomment-2849390832
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.platforms still takes "aarch64-darwin" as returned by `stdenv.hostPlatform.system`
