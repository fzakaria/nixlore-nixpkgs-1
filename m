From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtinfo: init at 6.4
Date: Mon, 03 Jun 2024 07:46:12 +0000
Message-ID: <285347.c2144500718@nixpkgs.nixlore.dev>
In-Reply-To: <285347@nixpkgs.nixlore.dev>
References: <285347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285347#issuecomment-2144500718
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see where the `package.nix` is used.

See https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories 

> I also don't know if the default should be `false`.

That's in order not to trigger too many rebuilds for a feature no body really misses.

> I also don't have commit rights 🤷

Yes but still your approval could have gave me confidence to self merge. If you don't feel comfortable, that's OK, I'll find someone else :).
