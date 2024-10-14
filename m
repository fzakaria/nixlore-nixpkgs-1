From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq-cli: init at 2024.3.922
Date: Mon, 14 Oct 2024 18:41:36 +0000
Message-ID: <348595.rc1799944105@nixpkgs.nixlore.dev>
In-Reply-To: <348595.rc1799927650@nixpkgs.nixlore.dev>
References: <348595@nixpkgs.nixlore.dev> <348595.rc1799927650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348595#discussion_r1799944105
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seq-cli/package.nix b/pkgs/by-name/se/seq-cli/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildDotnetModule,
> +  fetchFromGitHub,
> +  dotnetCorePackages,
> +  testers,
> +  seq-cli,

Thanks for the input! I've applied them now as suggested
