From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Thu, 03 Jul 2025 11:23:23 +0000
Message-ID: <421750.c3031908194@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3031908194
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be an option like `includeLanguageServers` that defaults to true for a seamless experience, but could be turned off to get a clean Zed. Having it enabled adds the language servers to the `extraPackages`. Further development could make it so that only servers required for the enabled extensions are added.
