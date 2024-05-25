From: "perstarkse" <perstarkse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Sat, 25 May 2024 06:24:07 +0000
Message-ID: <291516.rc1614382051@nixpkgs.nixlore.dev>
In-Reply-To: <291516.rc1582378977@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.rc1582378977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1614382051
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages, fetchPypi }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "epy";
> +  version = "2023.6.11";

Thank you for reviewing. Could you please clarify the suggestion of adding pyproject = true? 

I added the setuptools as build inputs to adhere with your checklist, and set format = "setuptools"; Could you please review again?
