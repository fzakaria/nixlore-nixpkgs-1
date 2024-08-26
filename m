From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Mon, 26 Aug 2024 21:20:15 +0000
Message-ID: <337557.rc1731840236@nixpkgs.nixlore.dev>
In-Reply-To: <337557.r2261670061@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev> <337557.r2261670061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#discussion_r1731840236
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -643,6 +643,8 @@ with pkgs;
>  
>    firefly-desktop = callPackage ../applications/misc/firefly-desktop { };
>  
> +  fragment-mono = callPackage ../data/fonts/fragment-mono { };
> +

```suggestion
```
