From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add protoc-go-inject-tag to nixpkgs
Date: Sat, 02 Mar 2024 01:41:30 +0000
Message-ID: <292481.rc1509803865@nixpkgs.nixlore.dev>
In-Reply-To: <292481@nixpkgs.nixlore.dev>
References: <292481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292481#discussion_r1509803865
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-go-inject-tag/package.nix b/pkgs/by-name/pr/protoc-go-inject-tag/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  ...

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
```
unless you have a good reason for ignoring arguments, you should only specify what you need.
