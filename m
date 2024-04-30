From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Tue, 30 Apr 2024 15:23:51 +0000
Message-ID: <308015.rc1585028272@nixpkgs.nixlore.dev>
In-Reply-To: <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1585028272
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec{

Minor blank-space nit:
```suggestion
buildGoModule rec {
```
