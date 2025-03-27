From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: jemalloc
Date: Thu, 27 Mar 2025 13:24:42 +0000
Message-ID: <380852.c2758033510@nixpkgs.nixlore.dev>
In-Reply-To: <380852@nixpkgs.nixlore.dev>
References: <380852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380852#issuecomment-2758033510
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found another candidate - https://github.com/NixOS/nixpkgs/pull/393724 (also re-enabling parallel building 🤞). Unfortunately the build does seem deterministic on the same system, so it's a little hard to test/reproduce.
