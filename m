From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Wed, 02 Jul 2025 18:25:25 +0000
Message-ID: <421750.c3028912813@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-3028912813
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo, the main problem here is the fact that Zed is a buggy imperative mess. We could work around this using a wrapper, but in some cases, Zed exclusively uses its downloaded binaries. If they were at least statically compiled…
What is the state of nixpkgs on the hard-coded paths inside Zed?
