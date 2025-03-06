From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Thu, 06 Mar 2025 17:34:03 +0000
Message-ID: <371906.rc1983788236@nixpkgs.nixlore.dev>
In-Reply-To: <371906.rc1983719475@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.rc1983719475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1983788236
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    '';
> +    dontConfigure = true;
> +    dontCheckForBrokenSymlinks = true;
> +    dontInstall = false;
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    doCheck = false;
> +    dontCheck = true;

about the dontCheck directive I got it from googling around, I was seeing some odd behaviour on my end building the package.
I got the ref here: https://discourse.nixos.org/t/how-to-skip-some-checks/35178/2

I could get rid of either and re-try it again
