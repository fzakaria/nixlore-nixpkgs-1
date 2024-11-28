From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mktxp: init at 1.2.9
Date: Thu, 28 Nov 2024 17:49:24 +0000
Message-ID: <359136.rc1862548734@nixpkgs.nixlore.dev>
In-Reply-To: <359136.patch.85771fe4de92@nixpkgs.nixlore.dev>
References: <359136@nixpkgs.nixlore.dev> <359136.patch.85771fe4de92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359136#discussion_r1862548734
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "akpw";
> +    repo = "mktxp";
> +    rev = "v${version}";
> +    hash = "sha256-LPCx5UJuL22aRbRYD+GkDAQ/0RCi+WJwvsF86ZQ01JY=";
> +  };
> +

```suggestion

  nativeBuildInputs = with python3Packages; [
    pypaInstallHook
    setuptoolsBuildHook
  ];

```
