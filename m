From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec: 0.1.3 -> 0.1.5
Date: Fri, 21 Mar 2025 17:37:47 +0000
Message-ID: <391345.c2744030884@nixpkgs.nixlore.dev>
In-Reply-To: <391345@nixpkgs.nixlore.dev>
References: <391345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391345#issuecomment-2744030884
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron There was a bug in Jule's `memcopy` function (unsafe pointer handling) that resulted in a segfault when combined with Clang's O3 & LTO. Everything's fixed now :)
