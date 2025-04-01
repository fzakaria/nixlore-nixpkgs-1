From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: 1.1.0 -> 2.0.0+git-2025-03-31
Date: Tue, 01 Apr 2025 12:49:36 +0000
Message-ID: <395070.rc2022790548@nixpkgs.nixlore.dev>
In-Reply-To: <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
References: <395070@nixpkgs.nixlore.dev> <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395070#discussion_r2022790548
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,31 @@
> [...]
>    darwin,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "code2prompt";
> -  version = "1.1.0";
> +  commit = "11a517e73105905e130f653a4bb7217f92cf8eb4";
> +  version = "2.0.0+git-2025-03-31";

```suggestion
  version = "2.0.0-unstable-2025-03-31";
```
