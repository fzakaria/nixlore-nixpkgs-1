From: "levigross" <levigross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.splunk-sdk: init at 2.1.0
Date: Fri, 13 Dec 2024 03:02:11 +0000
Message-ID: <364328.rc1883182911@nixpkgs.nixlore.dev>
In-Reply-To: <364328.rc1881448969@nixpkgs.nixlore.dev>
References: <364328@nixpkgs.nixlore.dev> <364328.rc1881448969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364328#discussion_r1883182911
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "splunk-sdk";
> +  version = "2.1.0";

Done :)
