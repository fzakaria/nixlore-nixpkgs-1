From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvtk: init at 0.30.0
Date: Sun, 25 Aug 2024 17:33:44 +0000
Message-ID: <328866.rc1730400478@nixpkgs.nixlore.dev>
In-Reply-To: <328866.rc1728104887@nixpkgs.nixlore.dev>
References: <328866@nixpkgs.nixlore.dev> <328866.rc1728104887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328866#discussion_r1730400478
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csvtk/package.nix b/pkgs/by-name/cs/csvtk/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  ...
> +}:

Could you update this so I can approve? I've seen other PRs where it is also asked, and just a handful of packages has it like this.
