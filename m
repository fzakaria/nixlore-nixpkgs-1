From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 20:53:11 +0000
Message-ID: <311811.rc1640347283@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632394563@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632394563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640347283
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/esh/default.nix b/pkgs/tools/text/esh/default.nix
> @@ -30,6 +30,14 @@ stdenv.mkDerivation rec {
>    doCheck = true;
>    checkTarget = "test";
>  
> +  # working around a bug in file. Was fixed in

Yep!
