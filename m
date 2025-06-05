From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-touch-detector: 1.12.5 -> 1.13.0
Date: Thu, 05 Jun 2025 02:42:12 +0000
Message-ID: <414115.rc2127831953@nixpkgs.nixlore.dev>
In-Reply-To: <414115.patch.816cfd86f48e@nixpkgs.nixlore.dev>
References: <414115@nixpkgs.nixlore.dev> <414115.patch.816cfd86f48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414115#discussion_r2127831953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubikey-touch-detector/package.nix b/pkgs/by-name/yu/yubikey-touch-detector/package.nix
> @@ -11,15 +11,15 @@
> [...]
>    pname = "yubikey-touch-detector";
> -  version = "1.12.5";
> +  version = "1.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "maximbaz";
>      repo = "yubikey-touch-detector";
>      rev = version;

```suggestion
    tag = version;
```
