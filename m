From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: init at 1.2.1
Date: Tue, 13 May 2025 18:53:52 +0000
Message-ID: <399797.rc2087445537@nixpkgs.nixlore.dev>
In-Reply-To: <399797.patch.bc797c58da46@nixpkgs.nixlore.dev>
References: <399797@nixpkgs.nixlore.dev> <399797.patch.bc797c58da46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399797#discussion_r2087445537
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  setuptools,
> +  pyserial,
> +  openpyxl,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysunspec2";
> +  version = "1.2.1";

You may want to patch the version field in setup.py, it currently states "1.2.0": https://github.com/sunspec/pysunspec2/blob/v1.2.1/setup.py#L12
Though I am not sure whether that matters at all.
