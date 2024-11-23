From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otree: init at 0.3.0
Date: Sat, 23 Nov 2024 11:39:16 +0000
Message-ID: <358397.rc1855177847@nixpkgs.nixlore.dev>
In-Reply-To: <358397.patch.1c005b9bf455@nixpkgs.nixlore.dev>
References: <358397@nixpkgs.nixlore.dev> <358397.patch.1c005b9bf455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358397#discussion_r1855177847
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "otree";
> +    rev = version;
> +    hash = "sha256-WvoiTu6erNI5Cb9PSoHgL6+coIGWLe46pJVXBZHOLTE=";
> +  };
> +
> +  cargoHash = "sha256-2eFGTpI4yevcxtgtGH+AufMDqsuhOH9CiyXUpjtdTDE=";
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.IOKit;

```suggestion
```

Should not be needed now after sdk rework
