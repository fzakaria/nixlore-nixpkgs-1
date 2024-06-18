From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Tue, 18 Jun 2024 03:14:18 +0000
Message-ID: <316730.rc1643683981@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1642806314@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1642806314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1643683981
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
> +
> +  nativeBuildInputs = [
> +    help2man
> +    pkg-config
> +  ];
> +
> +  doCheck = false;

NixOS provides a test framework that fires QEMU virtual machines. But we can do this another day.
