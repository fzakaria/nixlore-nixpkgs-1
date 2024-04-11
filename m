From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.asvetliakov.vscode-neovim: 1.7.1 -> 1.8.1
Date: Thu, 11 Apr 2024 22:31:31 +0000
Message-ID: <303474.rc1561820791@nixpkgs.nixlore.dev>
In-Reply-To: <303474.rc1561817834@nixpkgs.nixlore.dev>
References: <303474@nixpkgs.nixlore.dev> <303474.rc1561817834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303474#discussion_r1561820791
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -428,8 +428,8 @@ let
>          mktplcRef = {
>            name = "vscode-neovim";
>            publisher = "asvetliakov";
> -          version = "1.7.1";
> -          sha256 = "0ib4sjk7r370ckvaqb4yzgy7csy8pli9z2jhibhhwwcq2748ah4q";
> +          version = "1.8.1";
> +          sha256 = "0kqzry0cbvvy1pkbx5rhnk5ry7j91cbf11vz1s1jrqc7j0hq0yx8";

We are seeking to standardize in `hash`.
Can't delete the value of hash (sha256) and generate a new one? What's the problem?
