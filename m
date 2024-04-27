From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophish: init at 0.12.1
Date: Sat, 27 Apr 2024 14:57:29 +0000
Message-ID: <302110.rc1581843199@nixpkgs.nixlore.dev>
In-Reply-To: <302110.patch.490161ea25a4@nixpkgs.nixlore.dev>
References: <302110@nixpkgs.nixlore.dev> <302110.patch.490161ea25a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302110#discussion_r1581843199
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophish/package.nix b/pkgs/by-name/go/gophish/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}: buildGoModule rec {

```suggestion
}: 
buildGoModule rec {
```
