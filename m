From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:07:22 +0000
Message-ID: <346043.rc1786892763@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786193364@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786193364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786892763
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +        ];
> +      })
> +    ];
> +
> +    installPhase =
> +      let
> +        sdkName = "MacOSX${lib.versions.majorMinor sdkVersion}.sdk";
> +        sdkMajor = lib.versions.major sdkVersion;

That’s handled below.
