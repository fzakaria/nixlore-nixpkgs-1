From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.tree-sitter on aarch64-linux
Date: Wed, 12 Feb 2025 13:49:50 +0000
Message-ID: <372375.c2653768567@nixpkgs.nixlore.dev>
In-Reply-To: <372375@nixpkgs.nixlore.dev>
References: <372375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372375#issuecomment-2653768567
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the build failure by disabling tests in 3f33d0eedccc, but it can be improved with https://github.com/NixOS/nixpkgs/pull/377525
