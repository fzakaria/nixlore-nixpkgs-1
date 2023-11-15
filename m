From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenlayer: init at 0.5.0
Date: Wed, 15 Nov 2023 17:15:12 +0000
Message-ID: <267696.rc1394513728@nixpkgs.nixlore.dev>
In-Reply-To: <267696@nixpkgs.nixlore.dev>
References: <267696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267696#discussion_r1394513728
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenlayer-cli/package.nix b/pkgs/by-name/ei/eigenlayer-cli/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildGo121Module,
> +  fetchFromGitHub,
> +}:
> +buildGo121Module rec {

1.21 is the current default of buildGoModule and is the preferred way (:

```suggestion
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule rec {
```
