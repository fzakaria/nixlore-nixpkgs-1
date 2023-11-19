From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 19 Nov 2023 17:03:13 +0000
Message-ID: <265735.rc1398457921@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1398457921
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doctr/default.nix b/pkgs/development/python-modules/doctr/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +    owner = "mindee";
> +    repo = "doctr";
> +    rev = "v${version}";
> +    hash = "sha256-mBkSr2t9w4VATpeinLvIq7lpGnkqhR99HG3EjNTPSrk=";
> +  };
> +
> +  patches = [
> +    # TODO: Remove when https://github.com/mindee/doctr/pull/1373 is merged and available, or when nixpkgs has newer versions

```suggestion
    # https://github.com/mindee/doctr/pull/1373
```
