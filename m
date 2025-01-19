From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sst: init at 0.0.246
Date: Sun, 19 Jan 2025 19:05:45 +0000
Message-ID: <300478.rc1921614720@nixpkgs.nixlore.dev>
In-Reply-To: <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev> <300478.patch.e0e6cefba89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478#discussion_r1921614720
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sst/package.nix b/pkgs/by-name/ss/sst/package.nix
> @@ -0,0 +1,32 @@
> +{ pkgs
> +, lib
> +, fetchFromGitHub
> +, buildGoModule
> +,
> +}:

```suggestion
{
  lib,
  fetchFromGitHub,
  buildGoModule,
}:
```
