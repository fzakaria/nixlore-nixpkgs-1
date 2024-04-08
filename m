From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.2.3-unstable-2024-02-11 -> 1.2.3-2
Date: Mon, 08 Apr 2024 08:27:18 +0000
Message-ID: <302519.rc1555421227@nixpkgs.nixlore.dev>
In-Reply-To: <302519.patch.2b54eba0f403@nixpkgs.nixlore.dev>
References: <302519@nixpkgs.nixlore.dev> <302519.patch.2b54eba0f403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302519#discussion_r1555421227
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -41,30 +41,29 @@
> [...]
>    };
>  
>    strictDeps = true;
>  
>    # Configure the Flutter/Dart build
>    sourceRoot = "${src.name}/flutter";
> -  # curl https://raw.githubusercontent.com/rustdesk/rustdesk/16db977fd81e14af62ec5ac7760a7661a5c24be8/flutter/pubspec.lock | yq
> +  # curl https://raw.githubusercontent.com/rustdesk/rustdesk/1.2.3-1/flutter/pubspec.lock | yq

```suggestion
  # curl https://raw.githubusercontent.com/rustdesk/rustdesk/1.2.3-2/flutter/pubspec.lock | yq
```
Wouldn't this be the correct URL?
