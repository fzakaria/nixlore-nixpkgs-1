From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 1.5.2 -> 3.0.0
Date: Sun, 27 Oct 2024 12:42:52 +0000
Message-ID: <351641.rc1818081528@nixpkgs.nixlore.dev>
In-Reply-To: <351641.patch.a45065b13c25@nixpkgs.nixlore.dev>
References: <351641@nixpkgs.nixlore.dev> <351641.patch.a45065b13c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351641#discussion_r1818081528
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
> @@ -1,27 +1,31 @@
> [...]
> +  version = "3.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "ravachol";
>      repo = "kew";
>      rev = "v${version}";
> -    hash = "sha256-Om7v8eTlYxXQYf1MG+L0I5ICQ2LS7onouhPGosuK8NM=";
> +    hash = "sha256-5d04b0ZD+ueF6rwNfX+WSBv+gkO3kGdHtNhz6c5tTzs=";

```suggestion
    hash = "sha256-w0EenAgAw/7tSmMuAFSaPOdboHj4ox6lqFnAuuprYxE=";
```
