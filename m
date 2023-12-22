From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Allow overriding ollama's llama-cpp version
Date: Fri, 22 Dec 2023 01:34:54 +0000
Message-ID: <275930.c1867121645@nixpkgs.nixlore.dev>
In-Reply-To: <275930@nixpkgs.nixlore.dev>
References: <275930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275930#issuecomment-1867121645
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override `version` and `src` via `overrideAttrs`, as long as you consistently use `finalAttrs` in the package expression: https://github.com/NixOS/nixpkgs/blob/bfbfb344598544058481e254b9f0f174d05b5e6a/pkgs/by-name/ll/llama-cpp/package.nix#L39 https://github.com/NixOS/nixpkgs/blob/bfbfb344598544058481e254b9f0f174d05b5e6a/pkgs/by-name/ll/llama-cpp/package.nix#L46
