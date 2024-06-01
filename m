From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: luaPackages.lua-resty-openidc
Date: Sat, 01 Jun 2024 01:06:13 +0000
Message-ID: <291995.c2143188944@nixpkgs.nixlore.dev>
In-Reply-To: <291995@nixpkgs.nixlore.dev>
References: <291995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291995#issuecomment-2143188944
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cp: cannot stat 'third-party/lua-resty-hmac/lib/resty/hmac.lua': No such file or directory
>
> Error: Build error: Failed installing third-party/lua-resty-hmac/lib/resty/hmac.lua in /nix/store/f4fal2fi7807m92iyw7rni7pcgpx

It seems that `lua-resty-jwt` is broken cause it didn't fetch submodules.

Edit: apparently there's already a PR https://github.com/NixOS/nixpkgs/pull/314863
