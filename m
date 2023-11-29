From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klog-time-tracker: init at 6.2
Date: Wed, 29 Nov 2023 23:13:59 +0000
Message-ID: <270583.rc1409977902@nixpkgs.nixlore.dev>
In-Reply-To: <270583.patch.0a352c677ce5@nixpkgs.nixlore.dev>
References: <270583@nixpkgs.nixlore.dev> <270583.patch.0a352c677ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270583#discussion_r1409977902
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klog-time-tracker/package.nix b/pkgs/by-name/kl/klog-time-tracker/package.nix
> @@ -0,0 +1,22 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +buildGoModule rec {

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
```
