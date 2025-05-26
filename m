From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.gitui: init at 0-unstable-2025-05-26
Date: Mon, 26 May 2025 19:01:45 +0000
Message-ID: <411158.rc2107754764@nixpkgs.nixlore.dev>
In-Reply-To: <411158.rc2107658329@nixpkgs.nixlore.dev>
References: <411158@nixpkgs.nixlore.dev> <411158.rc2107658329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411158#discussion_r2107754764
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/gitui/default.nix b/pkgs/by-name/ya/yazi/plugins/gitui/default.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:
> +let
> +  pname = "gitui.yazi";

I have seen a lot more rec usage, but also some let uses.
I also didn't find anything on the contributing page, so this should be alright unless you wish to change it.
