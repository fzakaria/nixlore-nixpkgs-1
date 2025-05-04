From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix standalone on MacOS's system string is `arm64-apple-darwin` and not `aarch64-darwin`
Date: Sun, 04 May 2025 21:00:42 +0000
Message-ID: <401364.c2849414719@nixpkgs.nixlore.dev>
In-Reply-To: <401364@nixpkgs.nixlore.dev>
References: <401364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401364#issuecomment-2849414719
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To provide a bit more context, Darwin will be updating to LLVM 20 once staging opens up for post-25.05 changes. Having this change now lets us shake out any problems ahead of that change.
