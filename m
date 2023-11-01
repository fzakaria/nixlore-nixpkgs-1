From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Wed, 01 Nov 2023 03:45:16 +0000
Message-ID: <264716.rc1378363620@nixpkgs.nixlore.dev>
In-Reply-To: <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1378363620
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    python3.pkgs.pip
> +    git
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python script to simulate the display from \"The Matrix\" in terminal.";
> +    homepage = "https://github.com/will8211/unimatrix";
> +    license = licenses.gpl3;

`licenses.gpl3` is deprecated in favor of `licenses.gpl3Only` and `licenses.gpl3Plus`. You can read more about it here: https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206

```suggestion
    license = licenses.gpl3Only;
```
