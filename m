From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.tree-sitter on aarch64-linux
Date: Tue, 28 Jan 2025 00:58:39 +0000
Message-ID: <372375.c2617358770@nixpkgs.nixlore.dev>
In-Reply-To: <372375@nixpkgs.nixlore.dev>
References: <372375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372375#issuecomment-2617358770
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to wait with reporting to upstream until we narrowed down the changes, and turns out it was gcc14: 2113dc2020181400045527fac221a30d42100a64 is the first bad commit

Until a patch is made, I think we should pin to gcc13.
