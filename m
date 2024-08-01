From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with `matplotlib` and `jupyter` causes run-time Qt version conflicts in LXQt desktop environment
Date: Thu, 01 Aug 2024 19:23:24 +0000
Message-ID: <299385.c2263804897@nixpkgs.nixlore.dev>
In-Reply-To: <299385@nixpkgs.nixlore.dev>
References: <299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299385#issuecomment-2263804897
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue in the original post I experience myself. And moreover, there seems to be a requirement to have the same version of wayland stuff in flake as in the host system. And none of this is matplotlib-specific, I suspect.
