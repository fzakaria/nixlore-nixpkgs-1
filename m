From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.hiPrio` gets erased after calling `override` or `overrideAttrs`
Date: Sun, 30 Jun 2024 21:17:14 +0000
Message-ID: <323624.c2198760253@nixpkgs.nixlore.dev>
In-Reply-To: <323624@nixpkgs.nixlore.dev>
References: <323624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323624#issuecomment-2198760253
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's an easy workaround to apply, _if you know what the problem is_. But if you don't know already, I don't think the solution is obvious.

Do you see any downsides to adopting a merge function [such as this](https://github.com/tvlfyi/kit/blob/canon/readTree/default.nix#L69-L78)?
