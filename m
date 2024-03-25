From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.11] gnutls: 3.8.3 -> 3.8.4
Date: Mon, 25 Mar 2024 02:12:00 +0000
Message-ID: <298604.c2017087291@nixpkgs.nixlore.dev>
In-Reply-To: <298604@nixpkgs.nixlore.dev>
References: <298604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298604#issuecomment-2017087291
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this in favor of #298806 for 23.11.

There is something going on with the version of Nettle they vendor that is not happy with `pkgsStatic`. We fallback to the vendored version because they need it to support the RSA OAEP primitives they added and it's not present in a released version of Nettle.
