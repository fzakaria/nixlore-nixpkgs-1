From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahrplan: init at 1.1.2
Date: Sun, 20 Oct 2024 03:50:08 +0000
Message-ID: <349904.rc1807608496@nixpkgs.nixlore.dev>
In-Reply-To: <349904.rc1807592406@nixpkgs.nixlore.dev>
References: <349904@nixpkgs.nixlore.dev> <349904.rc1807592406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349904#discussion_r1807608496
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fahrplan/package.nix b/pkgs/by-name/fa/fahrplan/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-2QVaA2zqqFuxjkKbDXo+SNzkrDCxXiSYMUOftQ++wO4=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ dateutil requests texttable ];

No they don't: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
