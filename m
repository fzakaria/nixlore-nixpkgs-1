From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Fri, 06 Jun 2025 18:54:13 +0000
Message-ID: <388309.c2950206069@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-2950206069
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I will confirm 100% in ~100 years~a few hours when it finishes :)

This!

I personally am cross-compiling x86 NixOS on x64 – same error. My workaround is to build v24.05 instead and to hope I can upgrade that system w/o running into this. But now dist/build/unordered-containers-tests/unordered-containers-tests takes literally 7+ weeks. Wish me luck! :)

Edit: Had no luck – https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2493967262
