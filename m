From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Make it possible to configure using Lua
Date: Tue, 01 Jul 2025 15:55:58 +0000
Message-ID: <410308.c3024615434@nixpkgs.nixlore.dev>
In-Reply-To: <410308@nixpkgs.nixlore.dev>
References: <410308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410308#issuecomment-3024615434
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was affected by @natsukium's point. I think that if the fn is going to pass through `@attrs`, it shouldn't override valid attrs set by users.
