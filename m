From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Mon, 19 Feb 2024 18:33:17 +0000
Message-ID: <289108.c1952999394@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1952999394
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Thank you; I don't expect it to be the last. At the very least, I plan to keep ollama up to date.
I'm also going to try looking into compiling ollama without it's custom build script, using libraries built with nix.

I want to backport a newer ollama version to the latest stable as well, but I don't think that 0.1.24 is a good candidate given it's startup performance problem, so I'll probably wait for version 0.1.26 to release. It might actually be a good idea to update to 0.1.25 (master and stable), since I expect most users won't enable gpu acceleration, or even know that it's possible, so they won't be impacted by that version's inability to use amd gpus.
Could it be possible to automatically enable gpu acceleration if a graphics card is detected, like if the kernel has gpu driver modules enabled? Or is that information not available within nixpkgs?
