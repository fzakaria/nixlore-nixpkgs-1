From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 16:37:11 +0000
Message-ID: <378992.rc1939697992@nixpkgs.nixlore.dev>
In-Reply-To: <378992.patch.8a4b47d7cac5@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.patch.8a4b47d7cac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939697992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pythonImportsCheck = [ "objc" ];
> +
> +  meta = with lib; {
> +    description = "Python <-> Objective-C bridge";
> +    homepage = "https://github.com/ronaldoussoren/pyobjc";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ ];

This must be set
