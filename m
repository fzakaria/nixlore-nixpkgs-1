From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cfclient: init at 2025.2
Date: Sat, 31 May 2025 18:26:15 +0000
Message-ID: <410846.rc2118149357@nixpkgs.nixlore.dev>
In-Reply-To: <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
References: <410846@nixpkgs.nixlore.dev> <410846.patch.0b95d24dabdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410846#discussion_r2118149357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cflib/default.nix b/pkgs/development/python-modules/cflib/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    packaging
> +    libusb-package
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pyusb
> +    pyserial
> +  ];

Shouldn't these go into `dependencies`?
