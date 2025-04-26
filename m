From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e1s: add carlossless to maintainers
Date: Sat, 26 Apr 2025 03:58:11 +0000
Message-ID: <401801.rc2061144244@nixpkgs.nixlore.dev>
In-Reply-To: <401801.patch.a82e2fc71894@nixpkgs.nixlore.dev>
References: <401801@nixpkgs.nixlore.dev> <401801.patch.a82e2fc71894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401801#discussion_r2061144244
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
> @@ -25,6 +25,6 @@ buildGoModule {
>      changelog = "https://github.com/keidarcy/e1s/releases/tag/v${version}";
>      license = licenses.mit;
>      mainProgram = "e1s";
> -    maintainers = with maintainers; [ zelkourban ];
> +    maintainers = with maintainers; [ zelkourban carlossless ];

```suggestion
    maintainers = with maintainers; [
      zelkourban
      carlossless
    ];
```

Please fix the format using `nix fmt`
