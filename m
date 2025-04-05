From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: drop lzip and lzo dependencies
Date: Sat, 05 Apr 2025 15:29:21 +0000
Message-ID: <396356.c2780823927@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356#issuecomment-2780823927
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have a local commit dropping `lzo`. Currently checking `libidn2` as that gets flagged too.

`gettext` is being flagged and upstream suggests they are using `gnulib` for `gettext` now, but `gnutls` doesn't currently depend on `gnulib` so that one is likely a false positive.
