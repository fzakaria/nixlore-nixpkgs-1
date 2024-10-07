From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: do not use `--dbpath` arg when `--iac` is set
Date: Mon, 07 Oct 2024 09:07:49 +0000
Message-ID: <337736.rc1789827135@nixpkgs.nixlore.dev>
In-Reply-To: <337736.rc1787674417@nixpkgs.nixlore.dev>
References: <337736@nixpkgs.nixlore.dev> <337736.rc1787674417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337736#discussion_r1789827135
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -41,7 +54,7 @@ stdenv.mkDerivation {
>        for scanning directories.
>      '';
>      homepage = "https://docs.sysdig.com/en/docs/installation/sysdig-secure/install-vulnerability-cli-scanner/";
> -    mainProgram = "sysdig-cli-scanner";
> +    mainProgram = pname;

Got it, thank you Sandro
