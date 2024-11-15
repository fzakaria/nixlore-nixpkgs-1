From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Fri, 15 Nov 2024 22:26:35 +0000
Message-ID: <345941.rc1844602682@nixpkgs.nixlore.dev>
In-Reply-To: <345941.patch.da563aa66ffd@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev> <345941.patch.da563aa66ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#discussion_r1844602682
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -1,28 +1,51 @@
> [...]
> -  version = "7.7.5";
> +  version = "7.9.2";
>  
>    src = fetchFromGitHub {
>      owner = "jtv";
> -    repo = pname;
> +    repo = "libpqxx";
>      rev = version;

```suggestion
    rev = finalAttrs.version;
```
