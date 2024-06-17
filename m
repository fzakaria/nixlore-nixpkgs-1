From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiconv-darwin (static)
Date: Mon, 17 Jun 2024 17:46:15 +0000
Message-ID: <320448.c2173983665@nixpkgs.nixlore.dev>
In-Reply-To: <320448@nixpkgs.nixlore.dev>
References: <320448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320448#issuecomment-2173983665
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Meson expects to invoke `lipo` instead of `${targetPrefix}lipo`. This should be fixed on my ld64 branch, which provides a couple of tools unprefixed that build systems expect to call that way even when cross-compiling.
> 
> Do you have a link to that branch so I can test it? All good if not.

I’m pretty sure it’s been pushed publicly to https://github.com/NixOS/nixpkgs/pull/307880.
