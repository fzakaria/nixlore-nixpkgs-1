From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Mon, 16 Dec 2024 23:02:56 +0000
Message-ID: <352738.c2547064119@nixpkgs.nixlore.dev>
In-Reply-To: <352738@nixpkgs.nixlore.dev>
References: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2547064119
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked PR is ready for neovim but unless vim follows the same approach, we wont be able to "unpatch" the vim plugins.
What do you think @das_j @equirosa @philiptaron ? adding runtimeInputs could still be beneficial if only to embed LSP servers with their plugins but ideally we would stop patching the plugins IMO.
