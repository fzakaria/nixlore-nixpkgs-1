From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everest-mons: init at 2.0.0
Date: Fri, 12 Jul 2024 00:02:32 +0000
Message-ID: <294416.rc1674837000@nixpkgs.nixlore.dev>
In-Reply-To: <294416.r2173332135@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev> <294416.r2173332135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416#discussion_r1674837000
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7810,6 +7810,8 @@ self: super: with self; {
>  
>    monotonic = callPackage ../development/python-modules/monotonic { };
>  
> +  mons = callPackage ../tools/games/celeste/mons {};
> +

```suggestion
```
Since this is an application, not a library, please don't add it here.
