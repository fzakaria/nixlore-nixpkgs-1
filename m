From: "Arne-Zillhardt" <Arne-Zillhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CalCLI: init at 0.0.6
Date: Tue, 27 May 2025 03:10:04 +0000
Message-ID: <411196.rc2108071386@nixpkgs.nixlore.dev>
In-Reply-To: <411196.rc2107786545@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev> <411196.rc2107786545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196#discussion_r2108071386
X-GitHub-Login: Arne-Zillhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule {
> +  pname = "CalCLI";
> +  version = "0.0.6";

Thanks for the feedback, did change it
