From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.6.3 -> 6.7.4
Date: Sun, 16 Jun 2024 20:40:40 +0000
Message-ID: <319610.rc1641975707@nixpkgs.nixlore.dev>
In-Reply-To: <319610.patch.422d0aee60a9@nixpkgs.nixlore.dev>
References: <319610@nixpkgs.nixlore.dev> <319610.patch.422d0aee60a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319610#discussion_r1641975707
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -37,7 +37,7 @@ let
>      cargoDeps = if rustSupport then rustPlatform.fetchCargoTarball {
>        inherit src;
>        name = "mercurial-${version}";
> -      sha256 = "sha256-G5tzwoIGOgpVI35rYXDeelnBgTbAiq7BDcXCHQzqSrs=";
> +      sha256 = "sha256-FRa7frX2z9jQGFBXS2TpOUANs0+xwegNETUAQIU0S4o=";

```suggestion
      hash = "sha256-FRa7frX2z9jQGFBXS2TpOUANs0+xwegNETUAQIU0S4o=";
```
