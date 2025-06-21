From: "Sk7Str1p3" <Sk7Str1p3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Millennium
Date: Sat, 21 Jun 2025 10:06:13 +0000
Message-ID: <325142.c2993499775@nixpkgs.nixlore.dev>
In-Reply-To: <325142@nixpkgs.nixlore.dev>
References: <325142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325142#issuecomment-2993499775
X-GitHub-Login: Sk7Str1p3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging is currently impossible because `pkgsStatic` are building with `musl` only, and millennium should be used only with glibc
