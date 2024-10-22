From: "gkapfham" <gkapfham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Tue, 22 Oct 2024 19:57:12 +0000
Message-ID: <349444.c2430136529@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2430136529
X-GitHub-Login: gkapfham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, for reference, there is this discussion in the `quarto-cli` issue tracker about the Deno version: https://github.com/quarto-dev/quarto-cli/issues/10809.

The summary from the final comment is: "1.6.19 runs Deno 1.46.3 now."

However, my impression is that would not be a suitable version for resolving this issue that now NixOS does not support any Deno 1 versions. (I may be interpreting the version number for Deno incorrectly, with that said).

Okay, once there is an issue raised and you want me to comment, I would be glad to do so. I'm also willing to test a new release of Quarto in NixOS unstable if you want me to help. Let me know!
