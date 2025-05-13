From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: init at 1.2.1
Date: Tue, 13 May 2025 19:42:27 +0000
Message-ID: <399797.rc2087511524@nixpkgs.nixlore.dev>
In-Reply-To: <399797.rc2087445537@nixpkgs.nixlore.dev>
References: <399797@nixpkgs.nixlore.dev> <399797.rc2087445537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399797#discussion_r2087511524
X-GitHub-Login: cheriimoya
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

I probably wouldn't as this version line is all over the place... Just look at the history, for v1.1.7 its 1.1.9. I'd leave it as is.
