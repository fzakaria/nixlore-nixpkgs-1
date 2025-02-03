From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 16:35:35 +0000
Message-ID: <378992.rc1939695610@nixpkgs.nixlore.dev>
In-Reply-To: <378992.patch.a24313946ddb@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.patch.a24313946ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939695610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pythonImportsCheck = [ "Cocoa" ];
> +
> +  meta = with lib; {
> +    description = "PyObjC wrappers for the Cocoa frameworks on macOS";
> +    homepage = "https://github.com/ronaldoussoren/pyobjc";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ ];

this must be set
