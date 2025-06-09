From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miunlocktool: init at 1.5.9
Date: Mon, 09 Jun 2025 07:13:03 +0000
Message-ID: <411647.rc2135174983@nixpkgs.nixlore.dev>
In-Reply-To: <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
References: <411647@nixpkgs.nixlore.dev> <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411647#discussion_r2135174983
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miunlocktool/package.nix b/pkgs/by-name/mi/miunlocktool/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = with python3Packages; [ setuptools ];
> +  dependencies =
> +    [ android-tools ]
> +    ++ (with python3Packages; [
> +      requests
> +      colorama
> +      pycryptodomex
> +    ]);

```suggestion

  dependencies = with python3Packages; [
    requests
    colorama
    pycryptodomex
  ];
```
