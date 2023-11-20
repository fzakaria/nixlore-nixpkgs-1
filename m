From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Mon, 20 Nov 2023 10:09:35 +0000
Message-ID: <262131.c1818743508@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1818743508
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, I'm unable to get debug symbols working in the least on aarch64-darwin with a nix-built binary. With a cargo-built binary they work fine with the system lldb. Using nix's lldb doesn't seem to work for either.

I'm able to set the source-map workaround to get lldb to work with a nix-built binary on x86_64-linux.
