From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 18 Apr 2024 04:24:29 +0000
Message-ID: <304943.rc1569929377@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.99d4cc70557c@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.99d4cc70557c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1569929377
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/win-inet-pton/default.nix b/pkgs/development/python-modules/win-inet-pton/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  wheel,
> +}:
> +buildPythonPackage rec {
> +  pname = "win-inet-pton";
> +  version = "unstable-2019-02-19";

Same here with the version prefixing.
