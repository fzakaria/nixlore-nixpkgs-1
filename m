From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Sun, 13 Apr 2025 19:33:43 +0000
Message-ID: <377785.c2800091105@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2800091105
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that compiling torch 2.6.0 triggers an internal compiler error in GCC 14 on aarch64.
The fix has been merged into GCC trunk, but has not been backported to GCC 14 yet.
I submitted a PR https://github.com/NixOS/nixpkgs/pull/398407 which backports the fixes to GCC 14.
