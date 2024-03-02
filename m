From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: 4.2 -> 4.3
Date: Sat, 02 Mar 2024 18:39:21 +0000
Message-ID: <292845.r1912704474@nixpkgs.nixlore.dev>
In-Reply-To: <292845@nixpkgs.nixlore.dev>
References: <292845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292845#pullrequestreview-1912704474
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Convert `cmakeFlags` to `lib.cmakeBool`s;
2. Why `-DIMAGEMAGICK` is off, while MAGICK_LOCATION was set?
3. what about setting MAGICK_LOCATION as  an `env`?
