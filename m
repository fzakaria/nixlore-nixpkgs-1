From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsv: enable all features, qsvlite: init
Date: Thu, 16 Oct 2025 16:32:06 +0000
Message-ID: <407590.rc2436665652@nixpkgs.nixlore.dev>
In-Reply-To: <407590.patch.cfc1b4de701b@nixpkgs.nixlore.dev>
References: <407590@nixpkgs.nixlore.dev> <407590.patch.cfc1b4de701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407590#discussion_r2436665652
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -69,8 +76,10 @@ rustPlatform.buildRustPackage {
>        # or
>        unlicense
>      ];
> +    mainProgram = mainProgram;

```suggestion
    inherit mainProgram;
```
