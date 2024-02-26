From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Mon, 26 Feb 2024 15:29:43 +0000
Message-ID: <290731.c1964423749@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1964423749
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth adding a passthru in a follow-up PR for automatic version bumps. [An example](https://github.com/NixOS/nixpkgs/blob/724ed465edaae18bbdf787ca828889afa010e2d1/pkgs/applications/networking/instant-messengers/beeper/default.nix#L57-L69)
