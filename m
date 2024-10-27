From: "mcanouil" <mcanouil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Sun, 27 Oct 2024 17:56:18 +0000
Message-ID: <349444.c2440117568@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2440117568
X-GitHub-Login: mcanouil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't use this package or know anything about it. Does it make any sense to have without the render functionality?

The current issue is the same as future issues. All comes down to the same thing, *i.e.*, no dependency pinning.

The main feature is `quarto render`.
As I said, this package is fundamentally broken without dependency pinning.

In other words, there is no way for this package to work as intended by the Quarto maintainers (which are not the ones behind this NixOS package as the official answer is that Quarto does not support NixOS distribution at least for a foreseeable future).

Edit: in case it's not clear, putting back Deno 1.* won't change anything as Deno is not the only dependency on which Quarto relies on.
