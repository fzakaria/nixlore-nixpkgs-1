From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smassh: init at 3.1.3
Date: Sun, 14 Apr 2024 18:44:26 +0000
Message-ID: <302618.rc1564870348@nixpkgs.nixlore.dev>
In-Reply-To: <302618.patch.d05c932ab215@nixpkgs.nixlore.dev>
References: <302618@nixpkgs.nixlore.dev> <302618.patch.d05c932ab215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302618#discussion_r1564870348
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -649,6 +649,12 @@
>        fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191";
>      }];
>    };
> +  aimpizza = {
> +    email = "rickomo.us@gmail.com";
> +    name = "Rick Omonsky";
> +    github = "AimPizza";
> +    githubId = "64905268";

```suggestion
    githubId = 64905268;
```
