From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 2.1.155 -> 3.10.146
Date: Sat, 08 Jun 2024 09:43:23 +0000
Message-ID: <316368.rc1632001664@nixpkgs.nixlore.dev>
In-Reply-To: <316368.patch.00e6e2df8d6a@nixpkgs.nixlore.dev>
References: <316368@nixpkgs.nixlore.dev> <316368.patch.00e6e2df8d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316368#discussion_r1632001664
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/jx/default.nix b/pkgs/applications/networking/cluster/jx/default.nix
> @@ -1,49 +1,49 @@
> [...]
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {
>      broken = stdenv.isDarwin;
>      description = "Command line tool for installing and using Jenkins X";
>      mainProgram = "jx";
>      homepage = "https://jenkins-x.io";

It would be nice to have a `changelog = "https://github.com/jenkins-x/jx/releases/tag/v${version}";` attribute especially if the upgrade bot is able to bump the package.
