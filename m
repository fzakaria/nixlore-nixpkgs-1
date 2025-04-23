From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Wed, 23 Apr 2025 15:41:12 +0000
Message-ID: <400028.c2824733618@nixpkgs.nixlore.dev>
In-Reply-To: <400028@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#issuecomment-2824733618
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ight, libcurl stays, but I replaced that weird override with regular curl (since it did nothing) and openssl (it was linked implicitly)
