From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snx-rs: 2.9.0 -> 3.0.3
Date: Mon, 10 Feb 2025 14:59:44 +0000
Message-ID: <380867.rc1949257993@nixpkgs.nixlore.dev>
In-Reply-To: <380867.patch.7df3b3244756@nixpkgs.nixlore.dev>
References: <380867@nixpkgs.nixlore.dev> <380867.patch.7df3b3244756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380867#discussion_r1949257993
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
> @@ -18,13 +18,13 @@
> [...]
> +  version = "3.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "ancwrd1";
>      repo = "snx-rs";
> -    rev = "v2.9.0";
> -    hash = "sha256-9uTawt9Lk3YJbw8hzrP91bEaPGT1wZehrmCWDKYrw5w=";
> +    rev = "v3.0.3";

```suggestion
    tag = "v${version}";
```
