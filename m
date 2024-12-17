From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: 1.8.3 -> 1.9.0
Date: Tue, 17 Dec 2024 15:47:03 +0000
Message-ID: <365930.rc1888743641@nixpkgs.nixlore.dev>
In-Reply-To: <365930.patch.c044c57069ad@nixpkgs.nixlore.dev>
References: <365930@nixpkgs.nixlore.dev> <365930.patch.c044c57069ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365930#discussion_r1888743641
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -7,16 +7,16 @@
> [...]
>    pname = "talosctl";
> -  version = "1.8.3";
> +  version = "1.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "siderolabs";
>      repo = "talos";
>      rev = "v${version}";

Shouldn't this be `tag`?

```suggestion
    tag = "v${version}";
```
