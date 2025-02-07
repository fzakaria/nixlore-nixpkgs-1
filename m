From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textlsp: init at 0.3.2
Date: Fri, 07 Feb 2025 22:13:17 +0000
Message-ID: <380099.rc1947263367@nixpkgs.nixlore.dev>
In-Reply-To: <380099.rc1947263097@nixpkgs.nixlore.dev>
References: <380099@nixpkgs.nixlore.dev> <380099.rc1947263097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380099#discussion_r1947263367
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textlsp/package.nix b/pkgs/by-name/te/textlsp/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "textlsp";
> +  version = "0.3.2";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Dn3Jw7B3IjwJLivPtGeWJT1+6VV1UysB8T4PSPaqI1U=";
> +  };

Nit: also, add a space between it and the version. Also, don't set repo to pname, have it separate.
