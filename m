From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Sat, 04 Nov 2023 07:07:54 +0000
Message-ID: <264454.rc1382346800@nixpkgs.nixlore.dev>
In-Reply-To: <264454.rc1376887012@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.rc1376887012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1382346800
X-GitHub-Login: doronbehar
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

> so that how I intend to use it

What I meant was, how do you intend to run it in the background? Using systemd service you'd define in your NixOS configuration?
