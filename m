From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 30 Oct 2023 23:47:43 +0000
Message-ID: <264454.rc1376909347@nixpkgs.nixlore.dev>
In-Reply-To: <264454.rc1376887012@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.rc1376887012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1376909347
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/portmaster/default.nix b/pkgs/applications/networking/portmaster/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-XlFPM6EaoSGOV39aZW6fG9Quacw7Z4lSxDeSW2excL0=";
> +  };
> +
> +  vendorHash = "sha256-dj+XDrcbZXdIj1WlTb5Y+v88by54t3R8zLujjtKiudA=";
> +
> +  # integration tests require root access
> +  doCheck = false;

Not sure, pretty new to packaging in general, at it current state it just compiles and doesn't even start yet.
