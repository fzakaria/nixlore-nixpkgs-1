From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 10:12:05 +0000
Message-ID: <409306.c2897398385@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897398385
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern here with using the non-locale options was that LANGUAGE might be part of the locale1 DBus interface. It appears that’s not the case, and so using the normal environment variable options is no less correct.

That said, it would be nice to have locales automatically generated from the variable. But I barely know any Nix, so I doubt I’ll be able to write the necessary code easily, so for now I’ll just accept the minor inelegance in my config.
