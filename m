From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pressure-vessel does not detect pre-generated locales
Date: Thu, 05 Dec 2024 05:56:46 +0000
Message-ID: <354887.c2519248782@nixpkgs.nixlore.dev>
In-Reply-To: <354887@nixpkgs.nixlore.dev>
References: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887#issuecomment-2519248782
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm pretty sure I didn't see the error message anymore. Perhaps this regressed? Could you try the commit of the PR?

We might have to actually place it in `/usr/lib/locale`. Should be easy enough to realise using a bind-mount from the `$LOCALE_ARCHIVE` location.
