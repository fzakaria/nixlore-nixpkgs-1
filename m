From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datasketch: init at 1.9.0
Date: Mon, 14 Jul 2025 07:19:55 +0000
Message-ID: <424318.rc2204029223@nixpkgs.nixlore.dev>
In-Reply-To: <424318.rc2202405679@nixpkgs.nixlore.dev>
References: <424318@nixpkgs.nixlore.dev> <424318.rc2202405679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424318#discussion_r2204029223
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasketch/default.nix b/pkgs/development/python-modules/datasketch/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pytestCheckHook,
> +  aiounittest,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "datasketch";
> +  version = "1.6.5";
> +  format = "setuptools";

Ah, good to know, thanks! I was a bit unsure what do use here, as this version also still seems quite prevalent in Nixpkgs
