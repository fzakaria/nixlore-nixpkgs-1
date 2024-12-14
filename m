From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sla2pdf: init at 0.0.1
Date: Sat, 14 Dec 2024 15:53:32 +0000
Message-ID: <364909.rc1885104090@nixpkgs.nixlore.dev>
In-Reply-To: <364909.rc1885101826@nixpkgs.nixlore.dev>
References: <364909@nixpkgs.nixlore.dev> <364909.rc1885101826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364909#discussion_r1885104090
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +  scribus,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

updated:
https://github.com/NixOS/nixpkgs/blob/5a04e3634938684e81c3063166d9ed65f858bf50/pkgs/by-name/sl/sla2pdf/package.nix#L8
