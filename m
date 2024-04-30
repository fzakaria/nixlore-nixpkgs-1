From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coder: add kylecarbs to maintainers
Date: Tue, 30 Apr 2024 01:07:07 +0000
Message-ID: <307867.rc1584005410@nixpkgs.nixlore.dev>
In-Reply-To: <307867.patch.88cf7ffb5dfa@nixpkgs.nixlore.dev>
References: <307867@nixpkgs.nixlore.dev> <307867.patch.88cf7ffb5dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307867#discussion_r1584005410
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -100,7 +100,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      homepage = "https://coder.com";
>      license = lib.licenses.agpl3Only;
>      mainProgram = "coder";
> -    maintainers = with lib.maintainers; [ ghuntley urandom ];
> +    maintainers = with lib.maintainers; [ ghuntley urandom kylecarbs ];

```suggestion
    maintainers = with lib.maintainers; [ ghuntley kylecarbs urandom ];
```
(alphabetical order)
