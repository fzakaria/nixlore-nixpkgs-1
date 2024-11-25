From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-rebuild fail: error: 'buf-language-server' was removed as its development has moved to the 'buf' package
Date: Mon, 25 Nov 2024 18:50:50 +0000
Message-ID: <358914.c2498791683@nixpkgs.nixlore.dev>
In-Reply-To: <358914@nixpkgs.nixlore.dev>
References: <358914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358914#issuecomment-2498791683
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like `buf-language-server` is being brought in by whatever is providing `plugins.lsp.servers.bufls.cmd`. What are you configuring your editor with? Is that nixvim?
