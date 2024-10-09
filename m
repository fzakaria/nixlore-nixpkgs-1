From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openwebrxplus: init at 1.2.70
Date: Wed, 09 Oct 2024 19:53:28 +0000
Message-ID: <347566.rc1794146979@nixpkgs.nixlore.dev>
In-Reply-To: <347566.patch.84733506970a@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev> <347566.patch.84733506970a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566#discussion_r1794146979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openwebrxplus/package.nix b/pkgs/by-name/op/openwebrxplus/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +      rev = version;
> +      sha256 = "sha256-e0VEv9t4gVDxJEbDJm1aKSJeqlmhT/QimC3x4JJ6ke8=";
> +    };
> +
> +    nativeBuildInputs = [ cmake ninja pkg-config ];
> +
> +    buildInputs =
> +      [ libsamplerate fftwFloat csdr rtl-sdr soapysdr-with-plugins ];

```suggestion
    buildInputs = [
      libsamplerate
      fftwFloat
      csdr
      rtl-sdr
      soapysdr-with-plugins
    ];
```
