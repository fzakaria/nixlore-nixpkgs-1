From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 15:26:10 +0000
Message-ID: <276866.rc1459198906@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1454020938@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1454020938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459198906
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.thubrecht ];
> +
> +  options.services.bupstash = {
> +    package = mkPackageOption pkgs "bupstash" { };
> +
> +    server = {

I renamed it to `repositories` and used inspiration from the borgbackup module to setup authorized keys for the repos
