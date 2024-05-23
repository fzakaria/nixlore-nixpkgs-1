From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Thu, 23 May 2024 10:17:26 +0000
Message-ID: <299680.c2126742473@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2126742473
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ nix path-info --recursive result/ | grep zig
/nix/store/k172149v5q8jfxqji4blvs830pdm7xv4-zig-0.11.0
$ strings result/bin/zf | wc -l
593
$ strings result/bin/zf | grep /nix | wc -l
0
```
