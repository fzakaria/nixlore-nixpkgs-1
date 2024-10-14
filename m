From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlab: 5.19.0 -> 5.20.0
Date: Mon, 14 Oct 2024 09:31:44 +0000
Message-ID: <347995.c2410584606@nixpkgs.nixlore.dev>
In-Reply-To: <347995@nixpkgs.nixlore.dev>
References: <347995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347995#issuecomment-2410584606
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream issue fixed locally :) - tested on nix-community aarch64-linux. Should be good to go when CI is green.

I was wrong.. I tested it on x86_64-linux build box (no aarch64-linux build box is available yet :/). So let's wait for ofborg:

@ofborg build texlab
