From: "jrhahn" <jrhahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.firebase-admin: init at 6.6.0
Date: Fri, 31 Jan 2025 21:27:57 +0000
Message-ID: <375130.rc1938001368@nixpkgs.nixlore.dev>
In-Reply-To: <375130.rc1933101892@nixpkgs.nixlore.dev>
References: <375130@nixpkgs.nixlore.dev> <375130.rc1933101892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375130#discussion_r1938001368
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "firebase";
> +    repo = "firebase-admin-python";
> +    tag = "v${version}";
> +    hash = "sha256-BjYo/H5CBII9KjefhGUiEeLKBAAsnQABX+21R4pR8wE=";
> +  };
> +

done. moved it after ```disabled```
