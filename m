From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support `electron` on `x86_64-darwin`
Date: Fri, 22 Mar 2024 15:56:11 +0000
Message-ID: <296156.c2015395031@nixpkgs.nixlore.dev>
In-Reply-To: <296156@nixpkgs.nixlore.dev>
References: <296156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296156#issuecomment-2015395031
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it does require the non-free Xcode as written in the [build instructions](https://www.electronjs.org/docs/latest/development/build-instructions-macos#prerequisites), then a source-built Electron, even workable (with very less hope, since neither Homebrew nor MacPorts build it from source), is not cacheable on Hydra, so won't interest me much.
