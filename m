From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silx: init at 2.1.1, fabio: init at 24.4.0
Date: Tue, 19 Nov 2024 07:22:33 +0000
Message-ID: <340000.rc1847765340@nixpkgs.nixlore.dev>
In-Reply-To: <340000.patch.5b88237651f4@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev> <340000.patch.5b88237651f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000#discussion_r1847765340
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silx/package.nix b/pkgs/by-name/si/silx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    numpy
> +    matplotlib
> +    pyopengl
> +    python-dateutil
> +    pyside6
> +    fabio
> +  ];
> +

Please make sure the tests are run.
