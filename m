From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao-bin: init at 2.2.1
Date: Wed, 16 Apr 2025 08:42:55 +0000
Message-ID: <398935.rc2046415295@nixpkgs.nixlore.dev>
In-Reply-To: <398935.rc2045494443@nixpkgs.nixlore.dev>
References: <398935@nixpkgs.nixlore.dev> <398935.rc2045494443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398935#discussion_r2046415295
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao-bin/package.nix b/pkgs/by-name/op/openbao-bin/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  );
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +
> +  sourceRoot = ".";

  `sourceRoot = ".";`  is needed
