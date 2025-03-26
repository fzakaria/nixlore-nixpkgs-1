From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.11 -> 0.3.14-3
Date: Wed, 26 Mar 2025 20:13:56 +0000
Message-ID: <386864.c2755647234@nixpkgs.nixlore.dev>
In-Reply-To: <386864@nixpkgs.nixlore.dev>
References: <386864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386864#issuecomment-2755647234
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. It is a bit confusing that the regular nixfmt is not the right version for use in nixpkgs.

You can do either

- `nix-shell` (no arguments!) in nixpkgs repository root
- `nix-shell -p nixfmt-rfc-style`

To get the right one.
