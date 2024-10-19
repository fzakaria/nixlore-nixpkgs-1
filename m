From: "Balssh" <Balssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Sat, 19 Oct 2024 09:05:24 +0000
Message-ID: <348105.rc1807253124@nixpkgs.nixlore.dev>
In-Reply-To: <348105.rc1807080847@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.rc1807080847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1807253124
X-GitHub-Login: Balssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,

Removed it, thanks!
