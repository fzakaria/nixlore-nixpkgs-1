From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: unstable-2024-04-23 -> 0-unstable-2024-05-28
Date: Wed, 05 Jun 2024 08:12:09 +0000
Message-ID: <317380.rc1627220728@nixpkgs.nixlore.dev>
In-Reply-To: <317380.patch.9509a3b68c62@nixpkgs.nixlore.dev>
References: <317380@nixpkgs.nixlore.dev> <317380.patch.9509a3b68c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317380#discussion_r1627220728
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/themes.nix b/pkgs/applications/terminal-emulators/kitty/themes.nix
> @@ -5,13 +5,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "kitty-themes";
> -  version = "unstable-2024-04-23";
> +  version = "unstable-2024-05-28";

```suggestion
  version = "0-unstable-2024-05-28";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
