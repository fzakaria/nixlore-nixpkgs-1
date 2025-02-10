From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Mon, 10 Feb 2025 14:22:27 +0000
Message-ID: <380265.rc1949153144@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1949153144
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -25,9 +25,13 @@
>    rustfmt,
>    xdotool,
>    pipewire,
> +  buildDartApplication,
> +  cargo-expand,
> +  yq,
> +  callPackage,
> +  stdenv,

Unused
```suggestion
  cargo-expand,
  yq,
  callPackage,
```
