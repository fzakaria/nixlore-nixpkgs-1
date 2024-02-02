From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Fri, 02 Feb 2024 15:21:28 +0000
Message-ID: <279599.rc1476195939@nixpkgs.nixlore.dev>
In-Reply-To: <279599.r1859506815@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.r1859506815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1476195939
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37524,6 +37524,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) IOKit Foundation;
>    };
>  
> +  bugdom2 = callPackage ../games/bugdom2 { };
> +

```suggestion
```

And move to `pkgs/by-name` hierarchy, as suggested by the CI check.
