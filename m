From: "FireFragment" <FireFragment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Wed, 02 Jul 2025 18:53:44 +0000
Message-ID: <421750.c3029000136@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3029000136
X-GitHub-Login: FireFragment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in some cases, Zed exclusively uses its downloaded binaries

In case of language servers, i think zed always first searches for them in PATH and only then tries to download them
