From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install the official IVPN Desktop app
Date: Wed, 16 Apr 2025 17:27:12 +0000
Message-ID: <337129.c2810240548@nixpkgs.nixlore.dev>
In-Reply-To: <337129@nixpkgs.nixlore.dev>
References: <337129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337129#issuecomment-2810240548
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[From the PR](https://github.com/NixOS/nixpkgs/pull/388384#issuecomment-2800107827): on headless systems you won't want to have the UI around, so it should be optional for sure
Though whether it should be on or off by default is another question

Looking at some other modules with optional UI, off by default seems most common afaict
