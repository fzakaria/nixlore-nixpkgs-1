From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Sun, 20 Oct 2024 12:59:33 +0000
Message-ID: <349555.c2424949698@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2424949698
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the issue and PR that added the patch. It fixed a build failure on Linux. I tried looking through the history, but this behavior has been around for quite a while. I also assume it’s purity related, but I don’t know.

https://github.com/NixOS/nixpkgs/issues/151879

https://github.com/NixOS/nixpkgs/pull/153963
