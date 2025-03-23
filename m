From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-stac: init at 0.10.1
Date: Sun, 23 Mar 2025 01:40:32 +0000
Message-ID: <392056.rc2008989168@nixpkgs.nixlore.dev>
In-Reply-To: <392056.patch.f0f30014d7fb@nixpkgs.nixlore.dev>
References: <392056@nixpkgs.nixlore.dev> <392056.patch.f0f30014d7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392056#discussion_r2008989168
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rio-stac/default.nix b/pkgs/development/python-modules/rio-stac/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    jsonschema
> +    pytestCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];

does this even do anything? This is a library not a program...
