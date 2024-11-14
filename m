From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.cwl-eval: init at 1.0.12
Date: Thu, 14 Nov 2024 16:45:20 +0000
Message-ID: <273090.rc1842571223@nixpkgs.nixlore.dev>
In-Reply-To: <273090.patch.54db66dc2fa7@nixpkgs.nixlore.dev>
References: <273090@nixpkgs.nixlore.dev> <273090.patch.54db66dc2fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273090#discussion_r1842571223
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cwl-eval/default.nix b/pkgs/development/python-modules/cwl-eval/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-/55KEkHu2CBn6+dgXnz0TZI9fZ12TyIgNPyCFtDvMn0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +

Please enable tests or explain why they are disabled.
