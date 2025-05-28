From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 22:15:01 +0000
Message-ID: <411780.rc2112851757@nixpkgs.nixlore.dev>
In-Reply-To: <411780.rc2112679670@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.rc2112679670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112851757
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
> @@ -0,0 +1,25 @@
> +{

I'm moving this into the module directory, but I'm not sure how you mean I could remove the patch file because while I am wrapping the program I have to patch its source to change the neofetch config directory path inside the bash script
