From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailrise: init at 1.4.0
Date: Fri, 31 Jan 2025 22:22:11 +0000
Message-ID: <378359.rc1938046256@nixpkgs.nixlore.dev>
In-Reply-To: <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
References: <378359@nixpkgs.nixlore.dev> <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378359#discussion_r1938046256
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailrise/default.nix b/pkgs/development/python-modules/mailrise/default.nix
> @@ -0,0 +1,30 @@
> +{
> +  pkgs,
> +  lib,
> +  buildPythonPackage,
> +}:
> +buildPythonPackage {
> +  name = "mailrise";

I think setting `name` is not necessary when `pname` is set.
