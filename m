From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice (cross-compilation)
Date: Sun, 22 Jun 2025 21:30:56 +0000
Message-ID: <419090.c2994463818@nixpkgs.nixlore.dev>
In-Reply-To: <419090@nixpkgs.nixlore.dev>
References: <419090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419090#issuecomment-2994463818
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not, in fact, a Libreoffice build failure. It's one of the deps, and probably not the only one that fails.

Do you have any suggestions on how to debug such errors?

I assume its the `lp_solve` that fails to cross-compile? Do I have to create an issue for that instead?
