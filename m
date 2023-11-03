From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: fix build with clang 16
Date: Fri, 03 Nov 2023 18:47:00 +0000
Message-ID: <265247.c1792959740@nixpkgs.nixlore.dev>
In-Reply-To: <265247@nixpkgs.nixlore.dev>
References: <265247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265247#issuecomment-1792959740
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does have `#include <functional>` in the file.

I think the problem is that `std::mem_fun_ref` is deprecated in C++11 and removed in C++17.
