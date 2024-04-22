From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator won't launch.
Date: Mon, 22 Apr 2024 22:34:43 +0000
Message-ID: <305779.c2071062920@nixpkgs.nixlore.dev>
In-Reply-To: <305779@nixpkgs.nixlore.dev>
References: <305779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305779#issuecomment-2071062920
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a garbled window with missing icons on nixos-unstable 6143fc5eeb9c4f00163267708e26191d1e918932 which was introduced in https://github.com/NixOS/nixpkgs/pull/295980

``Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory`` messages were introduced earlier in https://github.com/NixOS/nixpkgs/pull/262424

So looks like something with nw.js. Updating to nw.js v0.87.0 just gives a solid black window and betaflight-configurator 10.10.0-RC4 doesn't help.
