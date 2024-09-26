From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: smartdns-rs
Date: Thu, 26 Sep 2024 07:03:26 +0000
Message-ID: <342484.c2376097790@nixpkgs.nixlore.dev>
In-Reply-To: <342484@nixpkgs.nixlore.dev>
References: <342484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342484#issuecomment-2376097790
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocfox/den/blob/master/pkgs/smartdns/package.nix

You can use it with overlay or
```sh
nix run github:ocfox/den#smartdns -- run -c <config>
```
