From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Wed, 05 Mar 2025 15:39:04 +0000
Message-ID: <383432.c2701319827@nixpkgs.nixlore.dev>
In-Reply-To: <383432@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#issuecomment-2701319827
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, some of the shenanigans will probably have to be delayed, as there's _something_ going on with XWayland that I don't fully understand yet. The remaining changes still save a few hundred rebuilds, so they're staying in.

Does this mean that it's no longer necessary to build chromium 3 times when touching mesa? That was my main problem with mesa testing before, since that eats massive amounts of memory and takes hours to complete even on a high end system. And QtWebView and different versions of gtk webview all required separate builds...
