From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ente-auth: 4.0.2 -> 4.1.6
Date: Fri, 20 Dec 2024 09:04:38 +0000
Message-ID: <366513.r2517084220@nixpkgs.nixlore.dev>
In-Reply-To: <366513@nixpkgs.nixlore.dev>
References: <366513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366513#pullrequestreview-2517084220
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

I agree with not backporting https://github.com/NixOS/nixpkgs/pull/363174 (that touches a few other packages) just for this package. Otherwise LGTM and tested on x86_64-linux.

Just curious, why was [`6afcee9` (#357503)](https://github.com/NixOS/nixpkgs/pull/357503/commits/6afcee95735c77f3fe99e4c013abfbc5c859aa8e) not backported? I think it's a pretty safe change.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
