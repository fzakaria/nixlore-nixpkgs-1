From: "ear7h" <ear7h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config for libraw asks for libstdc++ on darwin
Date: Fri, 08 Dec 2023 13:32:33 +0000
Message-ID: <272906.c1847171993@nixpkgs.nixlore.dev>
In-Reply-To: <272906@nixpkgs.nixlore.dev>
References: <272906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272906#issuecomment-1847171993
X-GitHub-Login: ear7h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround for this is to add `gcc.cc.lib` in `buildInputs` or `nix-shell` command:

```
nix-shell -p pkg-config libraw gcc.cc.lib
```
