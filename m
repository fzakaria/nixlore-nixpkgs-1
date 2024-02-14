From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: replace `rec {}` with `finalAttrs` & make overriding possible
Date: Wed, 14 Feb 2024 02:42:21 +0000
Message-ID: <288463.c1943001600@nixpkgs.nixlore.dev>
In-Reply-To: <288463@nixpkgs.nixlore.dev>
References: <288463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288463#issuecomment-1943001600
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this change, use overrideAttrs on Ruby won't change the instance used by Gems

@MidAutumnMoon can you provide an example expression ?

I am, not sure what `Gems` means in context when you override ruby derivation
