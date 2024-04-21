From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argc: 1.14.0 -> 1.17.0
Date: Sun, 21 Apr 2024 13:06:48 +0000
Message-ID: <292869.rc1573747102@nixpkgs.nixlore.dev>
In-Reply-To: <292869.patch.1bbaa82fbe89@nixpkgs.nixlore.dev>
References: <292869@nixpkgs.nixlore.dev> <292869.patch.1bbaa82fbe89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292869#discussion_r1573747102
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
> @@ -1,21 +1,22 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-Li/K5/SLG6JuoRJDz2DQoj1Oi9LQgZWHNvtZ1HVbj88=";
> +    hash = "sha256-OvWXlb1LfUDLOAwAD/LAxoR8Wg8CAgWPXg6d76X/CJI=";
>    };
>  
> -  cargoHash = "sha256-D1T9FWTvwKtAYoqFlR2OmLRLGWhPJ9D8J7lq/QKcBoM=";
> +  cargoHash = "sha256-8NbVVSu2y8jgx6z8K4pjKidnRY74DQtYB6ueW7oIPx0=";

```suggestion
  cargoHash = "sha256-7Xa3i/7PZAAB13SDdywv0tv0d+9G556mqFkYIg2Kn3U=";
```
