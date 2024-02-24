From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch2pr: init at 0.22.0
Date: Sat, 24 Feb 2024 10:41:00 +0000
Message-ID: <291104.rc1501396532@nixpkgs.nixlore.dev>
In-Reply-To: <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
References: <291104@nixpkgs.nixlore.dev> <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291104#discussion_r1501396532
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patch2pr/package.nix b/pkgs/by-name/pa/patch2pr/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, testers
> +, patch2pr
> +}:
> +
> +buildGoModule (self: {

```suggestion
buildGoModule rec {
```

buildGoModule does not recognize finalAttrs design pattern yet.
