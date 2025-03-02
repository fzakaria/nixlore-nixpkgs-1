From: "teknolog1k" <teknolog1k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: unleashed-recompiled
Date: Sun, 02 Mar 2025 17:07:50 +0000
Message-ID: <386262.c2692819161@nixpkgs.nixlore.dev>
In-Reply-To: <386262@nixpkgs.nixlore.dev>
References: <386262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386262#issuecomment-2692819161
X-GitHub-Login: teknolog1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, even compiling the project requires files from the Xbox 360 version of the game. It might be possible to make a package that compiles it locally given a path to the already-downloaded files, but I'd imagine there to be around a zero percent chance of being able to have Hydra build it automatically.

It's obviously not ideal, but the official flatpak version should probably still work on NixOS if you want to try that.
