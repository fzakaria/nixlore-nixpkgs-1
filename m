From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: only include used optional dependencies in check
Date: Tue, 07 Jan 2025 13:52:14 +0000
Message-ID: <369859.rc1905487185@nixpkgs.nixlore.dev>
In-Reply-To: <369859.rc1901435901@nixpkgs.nixlore.dev>
References: <369859@nixpkgs.nixlore.dev> <369859.rc1901435901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369859#discussion_r1905487185
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -97,5 +97,6 @@ buildPythonPackage rec {
>      changelog = "https://github.com/IdentityPython/pysaml2/blob/v${version}/CHANGELOG.md";
>      license = licenses.asl20;
>      maintainers = [ ];
> +    broken = true;

applied
