From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] curl: apply patches for CVE-2024-2398 and CVE-2024-2004
Date: Sat, 30 Mar 2024 11:11:17 +0000
Message-ID: <300199.c2028015672@nixpkgs.nixlore.dev>
In-Reply-To: <300199@nixpkgs.nixlore.dev>
References: <300199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300199#issuecomment-2028015672
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, the patches needs to be slightly adjusted for our version and it's used to bootstrap `fetchurl`

https://github.com/NixOS/nixpkgs/blob/d2067f9ca7e802b081e23474d4419489ab7fdf65/pkgs/tools/networking/curl/default.nix#L41-L44
