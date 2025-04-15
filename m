From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao-bin: init at 2.2.1
Date: Tue, 15 Apr 2025 21:02:12 +0000
Message-ID: <398935.rc2045494443@nixpkgs.nixlore.dev>
In-Reply-To: <398935.patch.9b4cd908e0d6@nixpkgs.nixlore.dev>
References: <398935@nixpkgs.nixlore.dev> <398935.patch.9b4cd908e0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398935#discussion_r2045494443
X-GitHub-Login: GaetanLepage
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

Isn't that a no-op?
