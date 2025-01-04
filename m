From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 04 Jan 2025 07:19:10 +0000
Message-ID: <367695.c2570477786@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2570477786
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to build this (rebasing on top of nixos-unstable). Ollama fails to use the GPU for me:
> Ollama server logs

Basically what @GZGavinZhao said...  It doesn't build for me - failing with RoCM llvm build errors; you most likely don't have `nixpkgs.config.rocmSupport = true;` set in your `configuration.nix`.
