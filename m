From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Fri, 04 Jul 2025 05:53:53 +0000
Message-ID: <419739.rc2184478880@nixpkgs.nixlore.dev>
In-Reply-To: <419739.patch.a4133153f18a@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.patch.a4133153f18a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2184478880
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfquery/default.nix b/pkgs/development/python-modules/pdfquery/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pdfquery";
> +  version = "0.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-oqKXTLMS/aT1aa3I1jN30l1cY2ckC0p7+xZTksc+Hc4=";
> +  };

github is a preferred source if possible
