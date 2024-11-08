From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatsu: 0.2.2 -> 0.3.0
Date: Fri, 08 Nov 2024 12:05:42 +0000
Message-ID: <354408.rc1834296945@nixpkgs.nixlore.dev>
In-Reply-To: <354408.patch.2a4fc94d33fb@nixpkgs.nixlore.dev>
References: <354408@nixpkgs.nixlore.dev> <354408.patch.2a4fc94d33fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354408#discussion_r1834296945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
> @@ -32,6 +25,8 @@ rustPlatform.buildRustPackage rec {
>    meta = {
>      description = "Self-hosted and fully-automated ActivityPub bridge for static sites";
>      homepage = "https://github.com/importantimport/hatsu";
> +    downloadPage = "https://github.com/importantimport/hatsu/releases";

```suggestion
```
this is mean for downloads which are not easy to find on the homepage or are entirely differnet
