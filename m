From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Sun, 02 Mar 2025 09:07:35 +0000
Message-ID: <385706.c2692634261@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#issuecomment-2692634261
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't seem to build in the default configuration according to OfBorg.  If the CMake compiler working tests are failing something is seriously wrong — overriding them is never going to be the right answer.

But presumably just the chmod should fix building in some pkgsLLVM configuration, so we could go ahead with just that.
