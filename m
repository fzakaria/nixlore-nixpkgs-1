From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusesoc: Updated to 2.4.3
Date: Wed, 24 Sep 2025 10:52:55 +0000
Message-ID: <419605.rc2375371965@nixpkgs.nixlore.dev>
In-Reply-To: <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
References: <419605@nixpkgs.nixlore.dev> <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419605#discussion_r2375371965
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
> @@ -2,26 +2,27 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-M36bXBgY8hR33AVDlHoH8PZJG2Bi0KOEI07IMns7R4w=";
> +    hash = "sha256-/CWwbLUvUWzQDG0EyfY4IF5G8+NehA/D+OwAuzpkBdU=";
>    };
>  
> +  patches = [ ./fusesoc-without-jsonschema2md.patch ];

You can use `pythonRemoveDeps` instead.
