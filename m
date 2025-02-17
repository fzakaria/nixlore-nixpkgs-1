From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pex: 2.29.0 -> 2.33.1
Date: Mon, 17 Feb 2025 11:37:28 +0000
Message-ID: <382697.rc1958084661@nixpkgs.nixlore.dev>
In-Reply-To: <382697.patch.2f9691732e44@nixpkgs.nixlore.dev>
References: <382697@nixpkgs.nixlore.dev> <382697.patch.2f9691732e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382697#discussion_r1958084661
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,25 +2,56 @@
> [...]
> +    cp ${uv-trampoline.x86_64-gui} pex/windows/stubs/uv-trampoline-x86_64-gui.exe
> +    cp ${uv-trampoline.x86_64-console} pex/windows/stubs/uv-trampoline-x86_64-console.exe
> +  '';
> +
> +  build-system = [ setuptools ];
>  
> -  # A few more dependencies I don't want to handle right now...
> +  # Module has no tests

This doesn't seem correct, pex has lots of tests upstream
