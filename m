From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 2.2.0-961 -> 3.0.0-1018
Date: Fri, 29 Dec 2023 18:23:27 +0000
Message-ID: <277313.rc1438364437@nixpkgs.nixlore.dev>
In-Reply-To: <277313.patch.1939f59d8dc1@nixpkgs.nixlore.dev>
References: <277313@nixpkgs.nixlore.dev> <277313.patch.1939f59d8dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277313#discussion_r1438364437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -1,34 +1,31 @@
> [...]
>  let
>    pname = "netcoredbg";
> -  version = "2.2.0-961";
> -  hash = "0gbjm8x40hzf787kccfxqb2wdgfks81f6hzr6rrmid42s4bfs5w7";
> +  build = "1018";
> +  release = "3.0.0";
> +  version = "${release}-${build}";
> +  sha256 = "sha256-9Rd0of1psQTVLaTOCPWsYgvIXN7apZKDQNxuZGj4vXw=";

```suggestion
  hash = "sha256-9Rd0of1psQTVLaTOCPWsYgvIXN7apZKDQNxuZGj4vXw=";
```
