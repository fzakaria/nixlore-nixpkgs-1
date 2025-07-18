From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: 2.2.0 -> 2.4.1
Date: Fri, 18 Jul 2025 01:50:13 +0000
Message-ID: <407403.rc2214702520@nixpkgs.nixlore.dev>
In-Reply-To: <407403.patch.ade11f7e2797@nixpkgs.nixlore.dev>
References: <407403@nixpkgs.nixlore.dev> <407403.patch.ade11f7e2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407403#discussion_r2214702520
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
> @@ -7,32 +7,45 @@
> [...]
>    pname = "wamr";
> -  version = "2.2.0";
> +  version = "2.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "bytecodealliance";
>      repo = "wasm-micro-runtime";
>      rev = "WAMR-${finalAttrs.version}";

```suggestion
    tag = "WAMR-${finalAttrs.version}";
```
