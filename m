From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Tue, 13 Feb 2024 12:33:53 +0000
Message-ID: <285338.rc1487771857@nixpkgs.nixlore.dev>
In-Reply-To: <285338.rc1485926431@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.rc1485926431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1487771857
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-9LAR+1MdT2YjsPAvmSIdiBTqUh5WYdJuREzLYHRMIMw=";
> +  };
> +in
> +python3Packages.buildPythonPackage {
> +  inherit pname version src;
> +
> +  propagatedBuildInputs = with python3Packages; [

Both are not even present on the code `¯\_(ツ)_/¯ `
