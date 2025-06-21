From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: added support for plugin alias handling
Date: Sat, 21 Jun 2025 17:05:02 +0000
Message-ID: <417247.rc2160086974@nixpkgs.nixlore.dev>
In-Reply-To: <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
References: <417247@nixpkgs.nixlore.dev> <417247.patch.b5b6e0193d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417247#discussion_r2160086974
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/plugins.nix b/pkgs/by-name/ca/caddy/plugins.nix
> @@ -89,34 +89,62 @@ caddy.overrideAttrs (

Sample output:

```console
$ /nix/store/l4l4dcxdxqp18i714fli0rbmriynbwny-caddy-2.10.0/bin/caddy build-info
go      go1.24.4
path    caddy
mod     caddy   (devel)
dep     cel.dev/expr    v0.19.1
dep     github.com/mholt/caddy-l4       v0.0.0-20250124234235-87e3e5e2c7f9
=>      github.com/oltdaniel/caddy-dns-netcup   v0.0.0-20250609190907-1de4cf24d747
build   -buildmode=exe
...
```
