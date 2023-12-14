From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.7.0 -> 0.16.1
Date: Thu, 14 Dec 2023 03:47:26 +0000
Message-ID: <273865.rc1426142101@nixpkgs.nixlore.dev>
In-Reply-To: <273865.rc1424746490@nixpkgs.nixlore.dev>
References: <273865@nixpkgs.nixlore.dev> <273865.rc1424746490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273865#discussion_r1426142101
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godeadcode/default.nix b/pkgs/development/tools/godeadcode/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchgit
> +}:
> +
> +buildGoModule rec {
> +  pname = "deadcode";
> +  version = "0.16.1";
> +
> +  src = fetchgit {

It was added in v0.16.1. Looks like `pkgs/development/tools/gotools/default.nix` is on v0.7.0, so maybe the better approach is to upgrade that to v0.16.1?
