From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imhex: 1.36.2 -> 1.37.0
Date: Tue, 18 Feb 2025 05:15:01 +0000
Message-ID: <383001.rc1959072304@nixpkgs.nixlore.dev>
In-Reply-To: <383001.patch.d218b1fa46c8@nixpkgs.nixlore.dev>
References: <383001@nixpkgs.nixlore.dev> <383001.patch.d218b1fa46c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383001#discussion_r1959072304
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -27,15 +27,15 @@
> [...]
> +  version = "1.37.0";
> +  patterns_version = "1.37.0";
>  
>    patterns_src = fetchFromGitHub {
>      name = "ImHex-Patterns-source-${patterns_version}";
>      owner = "WerWolv";
>      repo = "ImHex-Patterns";
>      rev = "ImHex-v${patterns_version}";

```suggestion
    tag = "ImHex-v${patterns_version}";
```
