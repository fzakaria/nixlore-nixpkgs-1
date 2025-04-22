From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix standalone on MacOS's system string is `arm64-apple-darwin` and not `aarch64-darwin`
Date: Tue, 22 Apr 2025 22:55:28 +0000
Message-ID: <401364.c2826946267@nixpkgs.nixlore.dev>
In-Reply-To: <401364@nixpkgs.nixlore.dev>
References: <401364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401364#issuecomment-2826946267
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't an error within nix itself, we switched things in nixpkgs on purpose due to Apple using `arm64` instead of `aarch64`.
