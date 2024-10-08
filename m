From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {flexcpp, bisoncpp}: adopt and update
Date: Tue, 08 Oct 2024 02:14:48 +0000
Message-ID: <347109.rc1791086480@nixpkgs.nixlore.dev>
In-Reply-To: <347109.patch.3e6397a81631@nixpkgs.nixlore.dev>
References: <347109@nixpkgs.nixlore.dev> <347109.patch.3e6397a81631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347109#discussion_r1791086480
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexcpp/package.nix b/pkgs/by-name/fl/flexcpp/package.nix
> @@ -0,0 +1,99 @@
> +{
> +  lib,
> +  bisoncpp,

I'm a little confused about this "recursive dependency" 🤔
