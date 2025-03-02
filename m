From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.blink-cmp: errors on startup
Date: Sun, 02 Mar 2025 16:38:41 +0000
Message-ID: <386404.c2692808429@nixpkgs.nixlore.dev>
In-Reply-To: <386404@nixpkgs.nixlore.dev>
References: <386404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386404#issuecomment-2692808429
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a warning that the plugin will use the lua version of the fuzzy matcher rather than the preferred Rust version. This changes its functionality and performance. https://cmp.saghen.dev/configuration/fuzzy#rust-vs-lua-implementation
