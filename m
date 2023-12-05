From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dnf4: init at 4.18.1
Date: Tue, 05 Dec 2023 00:30:32 +0000
Message-ID: <266635.rc1414695222@nixpkgs.nixlore.dev>
In-Reply-To: <266635.patch.0465f2806e56@nixpkgs.nixlore.dev>
References: <266635@nixpkgs.nixlore.dev> <266635.patch.0465f2806e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266635#discussion_r1414695222
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/default.nix b/pkgs/development/python-modules/dnf4/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  propagatedBuildInputs = [
> +    libcomps
> +    libdnf
> +    rpm
> +  ];
> +
> +  cmakeFlags = [
> +    "-DPYTHON_DESIRED=3"

should this also depend on `python.version`, for consistency sake?
