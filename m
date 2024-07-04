From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Thu, 04 Jul 2024 01:52:26 +0000
Message-ID: <307880.rc1664977535@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1664910748@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1664910748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1664977535
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
> @@ -0,0 +1,1239 @@
> +From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001

aarch64-darwin. This crash happened every time. I didn’t check x86_64-darwin. The crashes that happen there don’t happen reliably (i.e., you can retry the build, and it succeeds).

https://gist.github.com/reckenrode/33d69a3e0fb3b42610603b9c6c544c2c
