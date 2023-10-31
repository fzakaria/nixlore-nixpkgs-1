From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Tue, 31 Oct 2023 20:36:44 +0000
Message-ID: <263375.rc1378138946@nixpkgs.nixlore.dev>
In-Reply-To: <263375@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1378138946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpu-energy-meter/default.nix b/pkgs/tools/misc/cpu-energy-meter/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "sosy-lab";
> +    repo = "cpu-energy-meter";
> +    rev = version;
> +    hash = "sha256-QW65Z8mRYLHcyLeOtNAHjwPNWAUP214wqIYclK+whFw=";
> +  };
> +
> +  patchPhase = ''
> +    runHook prePatch

patchPhase should always be left as is, use pre and postPatch instead
