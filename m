From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] streamdeck-ui: 3.1.0 -> 4.1.2
Date: Wed, 12 Jun 2024 20:32:16 +0000
Message-ID: <318899.rc1637046958@nixpkgs.nixlore.dev>
In-Reply-To: <318899.patch.5881753f6213@nixpkgs.nixlore.dev>
References: <318899@nixpkgs.nixlore.dev> <318899.patch.5881753f6213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318899#discussion_r1637046958
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31670,7 +31670,7 @@ with pkgs;
>  
>    srain = callPackage ../applications/networking/irc/srain { };
>  
> -  streamdeck-ui = callPackage ../applications/misc/streamdeck-ui { };
> +  streamdeck-ui = callPackage ../by-name/st/streamdeck-ui/package.nix { };

```suggestion
```
