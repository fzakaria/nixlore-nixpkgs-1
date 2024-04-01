From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xray: 1.8.7 -> 1.8.9
Date: Mon, 01 Apr 2024 08:13:53 +0000
Message-ID: <297439.rc1546080906@nixpkgs.nixlore.dev>
In-Reply-To: <297439.patch.054b4ea8751b@nixpkgs.nixlore.dev>
References: <297439@nixpkgs.nixlore.dev> <297439.patch.054b4ea8751b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297439#discussion_r1546080906
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
> @@ -1,26 +1,26 @@
>  { lib
>  , fetchFromGitHub
>  , symlinkJoin
> -, buildGoModule
> +, buildGo122Module

this should be done in all-packages as per https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
