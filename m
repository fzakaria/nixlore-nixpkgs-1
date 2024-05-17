From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] canon-capt: init at 0.1.4.2-GxB
Date: Fri, 17 May 2024 01:31:03 +0000
Message-ID: <312291.rc1604234750@nixpkgs.nixlore.dev>
In-Reply-To: <312291.patch.7fa181801d6a@nixpkgs.nixlore.dev>
References: <312291@nixpkgs.nixlore.dev> <312291.patch.7fa181801d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312291#discussion_r1604234750
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canon-capt/package.nix b/pkgs/by-name/ca/canon-capt/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "canon-capt";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://github.com/mounaiban/captdriver/archive/8ecc3cde1ae9a20dcb015994bb0fea0dbefa2b83.zip";
> +    sha256 = "sha256-QE9GiRC5ExH+LlooJ2eEFtsmA1aWzRoRfxh92EX6Tb8=";
> +  };

You should use fetchFromGitHub - if you can't, maybe add a comment on why it won't work for this package.
