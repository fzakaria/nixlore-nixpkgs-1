From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-24.11 no ordering with samba module settings
Date: Mon, 09 Dec 2024 13:08:12 +0000
Message-ID: <357829.c2527880353@nixpkgs.nixlore.dev>
In-Reply-To: <357829@nixpkgs.nixlore.dev>
References: <357829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357829#issuecomment-2527880353
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see it like this, the issue currently is the mapping function settings -> text, the settings idea itself is good. Since we need a order-preserving mapping function for more complex setups [...]

It is conceivable that a user might want to have multiple include directives in one block - just order preservation might not be enough.
