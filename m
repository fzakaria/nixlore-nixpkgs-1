From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine-discord-ipc-bridge: unstable-2023-08-09 -> 0.0.3
Date: Sun, 10 Nov 2024 08:37:03 +0000
Message-ID: <353900.rc1835622450@nixpkgs.nixlore.dev>
In-Reply-To: <353900.patch.1fb012427efd@nixpkgs.nixlore.dev>
References: <353900@nixpkgs.nixlore.dev> <353900.patch.1fb012427efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353900#discussion_r1835622450
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -4,15 +4,15 @@
> [...]
> +  version = "0.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "0e4ef622";
>      repo = "wine-discord-ipc-bridge";
> -    rev = "f8198c9d52e708143301017a296f7557c4387127";
> -    hash = "sha256-tAknITFlG63+gI5cN9SfUIUZkbIq/MgOPoGIcvoNo4Q=";
> +    rev = "v${finalAttrs.version}";

nit

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
