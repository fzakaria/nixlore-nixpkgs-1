From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {libqalculate, qalculate-gtk, qalculate-qt}: 4.8.1 -> 4.9.0
Date: Thu, 30 Nov 2023 08:39:11 +0000
Message-ID: <271142.rc1410329966@nixpkgs.nixlore.dev>
In-Reply-To: <271142.patch.90a5c36a854f@nixpkgs.nixlore.dev>
References: <271142@nixpkgs.nixlore.dev> <271142.patch.90a5c36a854f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271142#discussion_r1410329966
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqalculate/default.nix b/pkgs/development/libraries/libqalculate/default.nix
> @@ -18,13 +18,13 @@
> [...]
> +  version = "4.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "qalculate";
>      repo = "libqalculate";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-4WqKlwVf4/ixVr98lPFVfNL6EOIfHHfL55xLsYqxkhY=";
> +    sha256 = "sha256-6W65dg2pZeio3ZVgVLQZrz/eReYcPiYf52zjcaRfE8E=";

```suggestion
    hash = "sha256-6W65dg2pZeio3ZVgVLQZrz/eReYcPiYf52zjcaRfE8E=";
```
