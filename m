From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Mon, 29 Apr 2024 20:19:28 +0000
Message-ID: <307792.rc1583696600@nixpkgs.nixlore.dev>
In-Reply-To: <307792.r2029528676@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.r2029528676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1583696600
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -55,14 +56,14 @@
>  
>  let
>    allSources = {
> -    letoram-arcan = {
> +    letoram-arcan = rec {

```suggestion
    letoram-arcan = {
```

https://github.com/NixOS/nix.dev/pull/967
