From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radian: convert to application
Date: Fri, 02 May 2025 18:48:07 +0000
Message-ID: <403632.rc2072017700@nixpkgs.nixlore.dev>
In-Reply-To: <403632.patch.a244d161ffac@nixpkgs.nixlore.dev>
References: <403632@nixpkgs.nixlore.dev> <403632.patch.a244d161ffac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403632#discussion_r2072017700
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11629,7 +11629,7 @@ with pkgs;
>        spatial
>        survival
>      ];
> -    radian = python3Packages.radian;
> +    radian = pkgs.radian;

```suggestion
```
