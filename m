From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btcpayserver: 2.1.0 -> 2.1.1
Date: Fri, 09 May 2025 12:01:51 +0000
Message-ID: <405550.rc2081525609@nixpkgs.nixlore.dev>
In-Reply-To: <405550.patch.ace06ce8e570@nixpkgs.nixlore.dev>
References: <405550@nixpkgs.nixlore.dev> <405550.patch.ace06ce8e570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405550#discussion_r2081525609
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "2.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "btcpayserver";
>      repo = "btcpayserver";
>      tag = "v${version}";
> -    sha256 = "sha256-vojRe64STkCKNn/es5+TyBAXvSBXkjjGLbykuKTEa5k=";
> +    sha256 = "sha256-5zvxLEQbKTcslcpq1JRgY/L0XWnQ4UyFWww6SGcTtcs=";

optional
https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

```suggestion
    hash = "sha256-5zvxLEQbKTcslcpq1JRgY/L0XWnQ4UyFWww6SGcTtcs=";
```
