From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 19:19:16 +0000
Message-ID: <380265.rc1948220228@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948220228
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -48,65 +57,72 @@ let
> [...]
> +flutter.buildFlutterApplication rec {
>    pname = "rustdesk";
> -  version = "1.3.2";
> +  version = "1.3.7";
>    src = fetchFromGitHub {
>      owner = "rustdesk";
>      repo = "rustdesk";
>      rev = version;

```suggestion
    tag = version;
```
