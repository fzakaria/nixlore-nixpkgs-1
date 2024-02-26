From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-search: init at 0.3.1
Date: Mon, 26 Feb 2024 08:08:49 +0000
Message-ID: <291391.rc1502184621@nixpkgs.nixlore.dev>
In-Reply-To: <291391.rc1501864250@nixpkgs.nixlore.dev>
References: <291391@nixpkgs.nixlore.dev> <291391.rc1501864250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291391#discussion_r1502184621
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-search/package.nix b/pkgs/by-name/js/json-search/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib
> +  , stdenv
> +  , fetchFromGitHub
> +  , json_c
> +  , pkg-config
> +}:

I format args like this on all the packages I create, it’s more readable. And quite honestly, It’s your proposal that I find ugly… But since this is not the point and it seems important to you, I’ll change it.
