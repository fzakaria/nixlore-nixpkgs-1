From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] flet-client-flutter: 0.24.1 -> 0.25.2
Date: Sat, 28 Dec 2024 11:57:44 +0000
Message-ID: <368599.rc1898897037@nixpkgs.nixlore.dev>
In-Reply-To: <368599.patch.ef7ee8f3b354@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev> <368599.patch.ef7ee8f3b354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599#discussion_r1898897037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
> @@ -14,17 +14,18 @@
>  , libplacebo
>  , _experimental-update-script-combinators
>  , flet-client-flutter
> +, fletTarget ? "linux"
>  }:
>  
>  flutter.buildFlutterApplication rec {

```suggestion
flutter324.buildFlutterApplication rec {
```
