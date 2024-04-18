From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 18 Apr 2024 04:24:09 +0000
Message-ID: <304943.rc1569929107@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.bb002ec813b8@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.bb002ec813b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1569929107
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworks/default.nix b/pkgs/development/python-modules/steamworks/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +  setuptools,
> +  wheel,
> +  psutil,
> +}:
> +buildPythonPackage rec {
> +  pname = "steamworks";
> +  version = "unstable-2023-11-25";

Same here with the prefixing of the version.
