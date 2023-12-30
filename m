From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqls: 0.2.22 -> 0.2.27
Date: Sat, 30 Dec 2023 12:24:35 +0000
Message-ID: <277706.rc1438581472@nixpkgs.nixlore.dev>
In-Reply-To: <277706.patch.1e9ffe172505@nixpkgs.nixlore.dev>
References: <277706@nixpkgs.nixlore.dev> <277706.patch.1e9ffe172505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277706#discussion_r1438581472
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sqls/default.nix b/pkgs/applications/misc/sqls/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.2.27";
>  
>    src = fetchFromGitHub {
>      owner = "lighttiger2505";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-xtvm/NVL98dRzQL1id/WwT/NdsnB7qTRVR7jfrRsabY=";
> +    sha256 = "sha256-zgaxk4QpaJuKIipGQlxsw80MUfX+UoaUwTkxeHtmrH8=";

```suggestion
    hash = "sha256-zgaxk4QpaJuKIipGQlxsw80MUfX+UoaUwTkxeHtmrH8=";
```
