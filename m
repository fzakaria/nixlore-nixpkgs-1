From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timg: 1.6.1 -> 1.6.2
Date: Mon, 12 May 2025 08:45:13 +0000
Message-ID: <406212.rc2084157878@nixpkgs.nixlore.dev>
In-Reply-To: <406212.patch.654f57cd3951@nixpkgs.nixlore.dev>
References: <406212@nixpkgs.nixlore.dev> <406212.patch.654f57cd3951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406212#discussion_r2084157878
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timg/package.nix b/pkgs/by-name/ti/timg/package.nix
> @@ -20,13 +20,13 @@
> [...]
>    pname = "timg";
> -  version = "1.6.1";
> +  version = "1.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "hzeller";
>      repo = "timg";
>      rev = "v${finalAttrs.version}";

It would be nice to update this, if it's ok for you:

```suggestion
    tag = "v${finalAttrs.version}";
```
