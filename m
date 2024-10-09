From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openwebrxplus: init at 1.2.70
Date: Wed, 09 Oct 2024 19:54:14 +0000
Message-ID: <347566.rc1794147774@nixpkgs.nixlore.dev>
In-Reply-To: <347566.patch.84733506970a@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev> <347566.patch.84733506970a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566#discussion_r1794147774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openwebrxplus/package.nix b/pkgs/by-name/op/openwebrxplus/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +    buildInputs =
> +      [ libsamplerate fftwFloat csdr rtl-sdr soapysdr-with-plugins ];
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/jketterl/owrx_connector";
> +      description =
> +        "A set of connectors that are used by OpenWebRX to interface with SDR hardware";

```suggestion
      description = "Set of connectors that are used by OpenWebRX to interface with SDR hardware";
```
