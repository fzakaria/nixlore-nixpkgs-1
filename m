From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jenkins-job-builder: fix build
Date: Mon, 09 Dec 2024 17:39:29 +0000
Message-ID: <363535.rc1876412945@nixpkgs.nixlore.dev>
In-Reply-To: <363535.patch.f56dd5eaa18d@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev> <363535.patch.f56dd5eaa18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535#discussion_r1876412945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
> @@ -39,6 +41,7 @@ buildPythonPackage rec {
>    '';
>  
>    dependencies = [
> +    packaging

This is only required from version 6.4.2 and onwards https://opendev.org/jjb/jenkins-job-builder/commit/7bf0dacd80d6da7b8562db05f9187140e42947c8
