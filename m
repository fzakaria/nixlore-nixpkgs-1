From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdbiDrivers: take upstream patch to prevent Gnucash buffer overflow triggered by glibc 2.38 fortification
Date: Mon, 18 Mar 2024 18:13:59 +0000
Message-ID: <296541.rc1529036110@nixpkgs.nixlore.dev>
In-Reply-To: <296541.rc1528664078@nixpkgs.nixlore.dev>
References: <296541@nixpkgs.nixlore.dev> <296541.rc1528664078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296541#discussion_r1529036110
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbi-drivers/default.nix b/pkgs/development/libraries/libdbi-drivers/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libdbi sqlite postgresql ] ++ lib.optional (libmysqlclient != null) libmysqlclient;
>  
> +  patches = [

Done. Force pushed 88801dab5eff529e79f066a7bb230842b876ccb1 .
