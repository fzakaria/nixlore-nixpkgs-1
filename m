From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: migrate from nodePackages
Date: Mon, 03 Feb 2025 21:56:51 +0000
Message-ID: <372221.rc1940091500@nixpkgs.nixlore.dev>
In-Reply-To: <372221.patch.f4e91ee85ca9@nixpkgs.nixlore.dev>
References: <372221@nixpkgs.nixlore.dev> <372221.patch.f4e91ee85ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372221#discussion_r1940091500
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -0,0 +1,53 @@
> +{

Please run `nixfmt-rfc-style` on this, so that the formatting check passes.
