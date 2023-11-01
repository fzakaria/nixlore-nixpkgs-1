From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 01 Nov 2023 19:52:17 +0000
Message-ID: <263375.rc1379268018@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1378138946@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1378138946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1379268018
X-GitHub-Login: lorenzleutgeb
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

Fixed in 2808b9721c4a
