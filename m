From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dolphin-emu: 5.0-21460 -> 2407, adopt
Date: Wed, 03 Jul 2024 12:44:55 +0000
Message-ID: <324187.rc1664133020@nixpkgs.nixlore.dev>
In-Reply-To: <324187.patch.67ed3e456887@nixpkgs.nixlore.dev>
References: <324187@nixpkgs.nixlore.dev> <324187.patch.67ed3e456887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324187#discussion_r1664133020
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -58,21 +58,16 @@
> [...]
> +  version = "2407";
>  
>    src = fetchFromGitHub {
>      owner = "dolphin-emu";
>      repo = "dolphin";
> -    rev = "a9544510468740b77cf06ef28daaa65fe247fd32";
> -    hash = "sha256-mhD7Uaqi8GzHdR7Y81TspvCnrZH2evWuWFgXMQ2c8g0=";
> +    rev = "b92e354389bb7c0bd114a8631b8af110d3cb3a14";

```suggestion
    rev = "refs/tags/${version}";
```
