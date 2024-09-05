From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapsync: 2.229 -> 2.290
Date: Thu, 05 Sep 2024 01:35:28 +0000
Message-ID: <337052.rc1744691433@nixpkgs.nixlore.dev>
In-Reply-To: <337052.patch.30034ed5a09c@nixpkgs.nixlore.dev>
References: <337052@nixpkgs.nixlore.dev> <337052.patch.30034ed5a09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337052#discussion_r1744691433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "imapsync";
>      homepage = "https://imapsync.lamiral.info/";
>      license = licenses.nlpl;
> -    maintainers = with maintainers; [ pSub ];
> +    maintainers = with maintainers; [ pSub motiejus ];

This is not nixfmt

```suggestion
    maintainers = with maintainers; [
      pSub
      motiejus
    ];
```

Please check result with formatter
