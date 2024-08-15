From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: init at 0.3.2
Date: Thu, 15 Aug 2024 15:34:39 +0000
Message-ID: <332936.rc1718578939@nixpkgs.nixlore.dev>
In-Reply-To: <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
References: <332936@nixpkgs.nixlore.dev> <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332936#discussion_r1718578939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  src = fetchFromGitHub {
> +    owner = "NotBalds";
> +    repo = "cwe-client-cli";
> +    rev = "v0.2.0";
> +    hash = "sha256-L53pcbT6tKfQP1MVFsQ6xSiqmxayEBHcFuOkFwkqKyc=";
> +  };

```suggestion

  src = fetchFromGitHub {
    owner = "NotBalds";
    repo = "cwe-client-cli";
    rev = "v0.2.0";
    hash = "sha256-L53pcbT6tKfQP1MVFsQ6xSiqmxayEBHcFuOkFwkqKyc=";
  };

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    glib
    dbus
    openssl_3
  ];
```

Just conventions
