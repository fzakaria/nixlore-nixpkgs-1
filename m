From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] knot-dns: 3.4.2 -> 3.4.3
Date: Sat, 07 Dec 2024 20:08:39 +0000
Message-ID: <362494.c2525296985@nixpkgs.nixlore.dev>
In-Reply-To: <362494@nixpkgs.nixlore.dev>
References: <362494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362494#issuecomment-2525296985
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on master for darwin the same way:

```
contrib/test_net................FAILED 3, 5-6, 10, 12-14, 16-22, 25-27, 37, 39-56, 58-74, 79-81, 86-96, 98-103, 105-110, 112-117, 119-124, 126-129
contrib/test_net_shortwrite.....FAILED 1-5, 7, 9
```
