From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: 1.1.0 -> 2.0.0+git-2025-03-31
Date: Tue, 01 Apr 2025 12:50:50 +0000
Message-ID: <395070.rc2022792621@nixpkgs.nixlore.dev>
In-Reply-To: <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
References: <395070@nixpkgs.nixlore.dev> <395070.patch.dbfa6b2faa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395070#discussion_r2022792621
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,31 @@
> [...]
> +  version = "2.0.0+git-2025-03-31";
>  
>    src = fetchFromGitHub {
>      owner = "mufeedvh";
>      repo = "code2prompt";
> -    rev = "v${version}";
> -    hash = "sha256-KZqh0Vq4Mn56PhUO1JUzVpNBAGOZqUAsj31Cj5K+Lyk=";
> +    rev = "${commit}";

```suggestion
    rev = "11a517e73105905e130f653a4bb7217f92cf8eb4";
```
