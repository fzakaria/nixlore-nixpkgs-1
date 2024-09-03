From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Tue, 03 Sep 2024 20:38:33 +0000
Message-ID: <323231.rc1742660544@nixpkgs.nixlore.dev>
In-Reply-To: <323231@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1742660544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/build-go-vendor.nix b/pkgs/by-name/st/stash/build-go-vendor.nix
> @@ -0,0 +1,15 @@
> +{

This can easily be inlined
