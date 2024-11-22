From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Fri, 22 Nov 2024 09:47:26 +0000
Message-ID: <320396.rc1853640312@nixpkgs.nixlore.dev>
In-Reply-To: <320396.patch.a53505b4523b@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.patch.a53505b4523b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1853640312
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make linux
> +    runHook postBuild
> +  '';
> +
> +  doCheck = false;

Mention why (no tests/tests fail/etc)
```suggestion
  doCheck = false;
```
