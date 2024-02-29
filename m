From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undbx: init at 0.22-unstable-2019-02-11
Date: Thu, 29 Feb 2024 12:46:05 +0000
Message-ID: <291663.rc1507521058@nixpkgs.nixlore.dev>
In-Reply-To: <291663.patch.bd84aa21a08e@nixpkgs.nixlore.dev>
References: <291663@nixpkgs.nixlore.dev> <291663.patch.bd84aa21a08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291663#discussion_r1507521058
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Extract e-mail messages from Outlook Express DBX files";
> +    homepage = "https://github.com/ZungBang/undbx";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl3Plus;

```suggestion
    license = licenses.gpl3Plus;
    mainProgram = "undbx";
```
