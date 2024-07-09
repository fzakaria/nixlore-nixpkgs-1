From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcsa: init at 1.26-unstable-2024-03-22
Date: Tue, 09 Jul 2024 13:04:20 +0000
Message-ID: <325787.rc1670495933@nixpkgs.nixlore.dev>
In-Reply-To: <325787.patch.75c4c3d421af@nixpkgs.nixlore.dev>
References: <325787@nixpkgs.nixlore.dev> <325787.patch.75c4c3d421af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325787#discussion_r1670495933
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcsa/package.nix b/pkgs/by-name/li/libcsa/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/csa";
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {
> +    description = "C code for cubic spline approximation of 2D scattered data.";

Sorry to ask you again, this time with trailling period :sweat_smile: 
Check docs on  https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
