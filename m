From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.gpio: init at 0.0.2
Date: Sun, 21 Jan 2024 11:01:22 +0000
Message-ID: <282370.rc1460810332@nixpkgs.nixlore.dev>
In-Reply-To: <282370.rc1460698878@nixpkgs.nixlore.dev>
References: <282370@nixpkgs.nixlore.dev> <282370.rc1460698878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282370#discussion_r1460810332
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/gpio/default.nix b/pkgs/servers/home-assistant/custom-components/gpio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "raboof";
> +    repo = "ha-gpio";
> +    rev = version;
> +    hash = "sha256-iLuTDqm/HuztMS//nSDrxxGAAs/rp0ODTtnTOQ5eAm4=";
> +  };
> +
> +  propagatedBuildInputs = [ home-assistant.python.pkgs.libgpiod ];

ah, so confusing to have different functions called `callPackage` - but nice ;)
