From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.165.0 -> 3.167.0
Date: Fri, 02 May 2025 16:17:13 +0000
Message-ID: <403633.c2847613215@nixpkgs.nixlore.dev>
In-Reply-To: <403633@nixpkgs.nixlore.dev>
References: <403633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403633#issuecomment-2847613215
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. That's something strange. However, on the previous PR there was the same behavior (with labels, at least) - #401782 
And all PR's with pulumi-bin package

Why does `nixpkgs-review` shows nothing - I do not know. 

I believe, that is due to how the package is declared itself. I've tried to checkout to the branch and run `nix-build -A pulumi-bin` on both Linux and MacOS instances and everything works fine
