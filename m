From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Sun, 08 Dec 2024 19:59:34 +0000
Message-ID: <355505.rc1875031778@nixpkgs.nixlore.dev>
In-Reply-To: <355505.rc1859271645@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.rc1859271645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1875031778
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  newScope,
> +  reposilite,
> +}:
> +lib.makeScope newScope (

@uku3lig You overlooked the `"reposilitePlugins"` so this broke cross eval.
[`e77c1ff` (#341067)](https://github.com/NixOS/nixpkgs/pull/341067/commits/e77c1ffcb4ef8bf0a89faf889c431efc7394f7b2)
