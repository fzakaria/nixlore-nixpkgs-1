From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: clean, format and fix build
Date: Sun, 18 Aug 2024 21:33:29 +0000
Message-ID: <335539.rc1721064806@nixpkgs.nixlore.dev>
In-Reply-To: <335539.rc1720923023@nixpkgs.nixlore.dev>
References: <335539@nixpkgs.nixlore.dev> <335539.rc1720923023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335539#discussion_r1721064806
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -41,51 +47,70 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = hatch; };
> +    updateScript = nix-update-script { };
> +  };
>  
> -  meta = with lib; {
> +  meta = {

I changed the order to be the "conventional" one (from what I have seen elsewhere in nixpkgs).
Is that OK for you ?
