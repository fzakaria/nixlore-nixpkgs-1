From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: deprecate sha256 attribute in fetchers in favor of hash = "<SRI hash>"
Date: Tue, 09 Jul 2024 17:09:35 +0000
Message-ID: <325892.c2218252553@nixpkgs.nixlore.dev>
In-Reply-To: <325892@nixpkgs.nixlore.dev>
References: <325892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325892#issuecomment-2218252553
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can still use the SRI sha256 hash in the `sha256` attr.

Yes, it's like `sha256 = "sha256-..."`, if after some day we decide to use sha512 by default, it will become `sha256 = "sha512-"`
