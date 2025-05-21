From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: 0.27.0 -> 0.29.0
Date: Wed, 21 May 2025 02:16:27 +0000
Message-ID: <408589.rc2099166561@nixpkgs.nixlore.dev>
In-Reply-To: <408589.patch.0b843987c924@nixpkgs.nixlore.dev>
References: <408589@nixpkgs.nixlore.dev> <408589.patch.0b843987c924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408589#discussion_r2099166561
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kind/package.nix b/pkgs/by-name/ki/kind/package.nix
> @@ -10,21 +10,21 @@
>  
>  buildGoModule rec {
>    pname = "kind";
> -  version = "0.27.0";
> +  version = "0.28.0";

0.28.0 updated to containerd v2.1.0, and it is reported with CVE-2025-47290

https://github.com/containerd/containerd/security/advisories/GHSA-cm76-qm8v-3j95

https://github.com/kubernetes-sigs/kind/compare/v0.27.0...v0.28.0#diff-55b511fe27bbfb1625d543b65b6b81e030b8ca93b9437b8b48666344ae9d162dR125

Released https://github.com/kubernetes-sigs/kind/releases/tag/v0.29.0 which applied the patch
