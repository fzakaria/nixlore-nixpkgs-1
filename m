From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart-sass: add passthru.updateScript, 1.69.0 -> 1.70.0
Date: Sun, 21 Jan 2024 00:14:16 +0000
Message-ID: <282442.rc1460694378@nixpkgs.nixlore.dev>
In-Reply-To: <282442.patch.8d39a979310e@nixpkgs.nixlore.dev>
References: <282442@nixpkgs.nixlore.dev> <282442.patch.8d39a979310e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282442#discussion_r1460694378
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dart-sass/default.nix b/pkgs/development/tools/misc/dart-sass/default.nix
> @@ -10,22 +10,24 @@
>  }:
>  
>  let
> -  sass-language = fetchFromGitHub {
> +  embedded-protocol-version = "2.4.0";
> +
> +  embeded-protocol = fetchFromGitHub {

```suggestion
  embedded-protocol = fetchFromGitHub {
```
