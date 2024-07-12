From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser(fix): use pip install
Date: Fri, 12 Jul 2024 16:15:16 +0000
Message-ID: <326464.rc1676160461@nixpkgs.nixlore.dev>
In-Reply-To: <326464.patch.f9f03f7297f8@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev> <326464.patch.f9f03f7297f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464#discussion_r1676160461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -62,8 +64,7 @@ python3.pkgs.buildPythonApplication {
>      adblock
>      # for the qute-bitwarden user script to be able to copy the TOTP token to clipboard
>      pyperclip
> -  ] ++ lib.optional stdenv.isLinux qtwayland
> -  );
> +  ]);

```suggestion
  ];
```
