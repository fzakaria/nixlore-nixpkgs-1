From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gnat (for aarch64-darwin)
Date: Wed, 26 Feb 2025 13:07:55 +0000
Message-ID: <385174.c2684910723@nixpkgs.nixlore.dev>
In-Reply-To: <385174@nixpkgs.nixlore.dev>
References: <385174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385174#issuecomment-2684910723
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't really work on x86_64-darwin either: https://hydra.nixos.org/job/nixpkgs/trunk/gnat.x86_64-darwin

I'm sure (at least as of last December) that gnat actually builds on a machine with Xcode command line tools installed, so I'd consider it a regression if #361939 or #385189 breaks it on the same machine. I don't have time to investigate the impurity, though...
