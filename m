From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Wed, 01 Nov 2023 04:33:56 +0000
Message-ID: <264410.rc1378382803@nixpkgs.nixlore.dev>
In-Reply-To: <264410.rc1378270315@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.rc1378270315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1378382803
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +
> +  src = fetchzip {
> +    url = "https://download.lenovo.com/pccbbs/mobiles/r1slf01w.zip";
> +    sha256 = "sha256-eY3QsoiBMVuIlT9XY2wI5kc89opgHE7nQa9n71vFpsM=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];

Ah! I didn't spot that. I think I'm so used to seeing the `autoPatchelfHook` that I didn't even consider it could be run manually. Feel free to mark as resolved.
