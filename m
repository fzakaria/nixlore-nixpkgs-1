From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsraft: init at 0.21
Date: Mon, 20 Nov 2023 20:20:02 +0000
Message-ID: <268804.rc1399706284@nixpkgs.nixlore.dev>
In-Reply-To: <268804.r1740620634@nixpkgs.nixlore.dev>
References: <268804@nixpkgs.nixlore.dev> <268804.r1740620634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268804#discussion_r1399706284
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11195,6 +11195,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security Foundation;
>    };
>  
> +  newsraft = callPackage ../by-name/ne/newsraft { };

```suggestion
```
