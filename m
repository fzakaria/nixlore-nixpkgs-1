From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpeas2 cannot find lua lgi package
Date: Thu, 04 Apr 2024 22:56:22 +0000
Message-ID: <301380.c2038408788@nixpkgs.nixlore.dev>
In-Reply-To: <301380@nixpkgs.nixlore.dev>
References: <301380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301380#issuecomment-2038408788
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. It was supposed to have been fixed by https://github.com/NixOS/nixpkgs/commit/0f6ddea2ff3b20c536b1530f66ee306014b39d83, which is in nixos-unstable according to https://nixpk.gs/pr-tracker.html?pr=292500 but `libpeas2` still does not build for me.
