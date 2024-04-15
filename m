From: "AimPizza" <AimPizza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smassh: init at 3.1.3
Date: Mon, 15 Apr 2024 12:14:54 +0000
Message-ID: <302618.rc1565688230@nixpkgs.nixlore.dev>
In-Reply-To: <302618.rc1564870348@nixpkgs.nixlore.dev>
References: <302618@nixpkgs.nixlore.dev> <302618.rc1564870348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302618#discussion_r1565688230
X-GitHub-Login: AimPizza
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

What I do wonder though, is squashing and force-pushing after every change the correct approach?
