From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexpect: init at 1.0.22
Date: Fri, 07 Mar 2025 21:38:40 +0000
Message-ID: <388026.rc1985745124@nixpkgs.nixlore.dev>
In-Reply-To: <388026.patch.71a371736de1@nixpkgs.nixlore.dev>
References: <388026@nixpkgs.nixlore.dev> <388026.patch.71a371736de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388026#discussion_r1985745124
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexpect/default.nix b/pkgs/development/python-modules/pyexpect/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    unittestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "pyexpect" ];
> +
> +  meta = {
> +    description = "Minimal but very flexible implementation of the expect pattern";
> +    homepage = "https://github.com/dwt/pyexpect";

consider adding changelog
