From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 16:36:01 +0000
Message-ID: <378992.rc1939696299@nixpkgs.nixlore.dev>
In-Reply-To: <378992.patch.a24313946ddb@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.patch.a24313946ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939696299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [
> +    darwin.libffi
> +    darwin.DarwinTools
> +  ];
> +
> +  # Put sw_vers in PATH
> +  preBuild = ''
> +    export PATH="${darwin.DarwinTools}/bin:$PATH"

Why not use nativeBuildInputs?
