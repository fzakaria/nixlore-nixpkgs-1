From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homeassistant: aiohttp_fast_zlib: zlib_ng not available, performance degraded
Date: Sat, 27 Jul 2024 12:49:20 +0000
Message-ID: <330377.c2254141022@nixpkgs.nixlore.dev>
In-Reply-To: <330377@nixpkgs.nixlore.dev>
References: <330377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330377#issuecomment-2254141022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try enabling the isal component?

```nix
services.home-assistant.extraComponents = [ "isal" ];
```

https://www.home-assistant.io/integrations/isal
