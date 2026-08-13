From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zed-editor`: when JSON LSP is not included `PATH` by default, leading to more difficult configuration
Date: Thu, 13 Aug 2026 03:33:10 +0000
Message-ID: <421750.c5275622795@nixpkgs.nixlore.dev>
In-Reply-To: <421750@nixpkgs.nixlore.dev>
References: <421750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421750#issuecomment-5275622795
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused upstream a bit of trouble with https://github.com/zed-industries/package-version-server/issues/8 and #440455 it probably should be included in the zed editor as a dependency. Also with bash support being integrated in the main editor now ``ShellCheck`` should be added as well since the bash lsp depends on that.
