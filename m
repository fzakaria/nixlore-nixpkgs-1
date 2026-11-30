From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Mon, 30 Nov 2026 09:22:13 +0000
Message-ID: <405028.rc4737087632@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc4708733716@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc4708733716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4737087632
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-kVI/nq1zwdb+zJddXG4L/jY/v1N8XwvzCbzQ+U+UQbI=";
> +  };
> +
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  pythonImportsCheck = [ "statemachine" ];

Now using masters python-statemachine
