From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zeromq` package is missing optional features provided by other distributions
Date: Wed, 28 Aug 2024 14:58:59 +0000
Message-ID: <337508.c2315605886@nixpkgs.nixlore.dev>
In-Reply-To: <337508@nixpkgs.nixlore.dev>
References: <337508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337508#issuecomment-2315605886
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> override_dh_auto_configure:
> 	dh_auto_configure -- --with-pgm --with-libsodium --with-norm=yes \
> 		--with-libgssapi_krb5=yes --disable-Werror
> ```

Is OpenPGM or NORM even present in `nixpkgs`? I don't think that we can enable these.
