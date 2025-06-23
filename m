From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.useful-types: init at 0.2.1
Date: Mon, 23 Jun 2025 15:54:13 +0000
Message-ID: <419086.rc2161958092@nixpkgs.nixlore.dev>
In-Reply-To: <419086.rc2161402377@nixpkgs.nixlore.dev>
References: <419086@nixpkgs.nixlore.dev> <419086.rc2161402377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419086#discussion_r2161958092
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/useful-types/default.nix b/pkgs/development/python-modules/useful-types/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    flit-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];

Ah, thank you

I should have looked at this section in the manual: https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters
