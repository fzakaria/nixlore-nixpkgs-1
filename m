From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Wed, 23 Apr 2025 16:23:47 +0000
Message-ID: <400078.c2824854119@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2824854119
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2819244741 to me indicates that the imageio backend depends on some impure library from the macOS install, which explains why the pinning tests break on some hosts but not all. If the build passes on hydra then this sounds like a problem for upstream.
